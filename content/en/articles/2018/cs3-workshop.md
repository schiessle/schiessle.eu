+++
date = "2018-02-01T19:00:00+02:00"
categories = ["english"]
type = "post"
tags = ["Nextcloud", "cs3", "ocm", "cloud", "federation", "slides"]
image = "articles/slides/cs3-2018/slide1.jpg"
title = "CS3 Workshop 2018 - Global Scale and the future of Federated Cloud Sharing"
summary = "Enable large organisations to scale Nextcloud beyond the typical limitations. As part of Global Scale we will also work on Cloud Federation 2.0, based on the Open Cloud Mesh specification"
location = "Krakow, Poland"
slides = "true"
headerImage = "globalscale.jpg"
aliases = '/articles/2018/02/01/cs3-workshop-2018-global-scale-and-the-future-of-federated-cloud-sharing/'
+++

At this years [CS3 Workshop in Krakow](http://cs3.cyfronet.pl/) I presented the current state of Nextcloud's Global Scale architecture. Probably the most interesting part of the talk was the current development in the area of Federated Cloud Sharing, a central component of Global Scale. Originally, Federated Cloud Sharing was developed [by Frank Karlitschek and me in 2014](https://www.schiessle.org/articles/2016/07/04/history-and-future-of-cloud-federation/) at ownCloud. These day it enables cloud solutions from ownCloud, Pydio and Nextcloud to exchange files.

As part of Global Scale we will add federated group sharing in the coming months. Further we want to enable apps to provide additional "federated share providers" in order to implement federated calendar sharing, federated contact sharing and more.

The next iteration of Federated Cloud Sharing will be based on the [Open Cloud Mesh (OCM) specification](https://github.com/GEANT/OCM-API). The [Open Cloud Mesh initiative](https://wiki.geant.org/display/OCM/Open+Cloud+Mesh) by GÉANT aims to turn our original idea of Federated Cloud Sharing into a vendor neutral standard. Something I explicitly support. In the process of implementing OCM we will propose some minor changes and additions to the existing specification to meet all our requirements. Directly after my talk I received a lot of positive feedback from different members of the Open Cloud Mesh initiative. I was especially happy to hear that PowerFolder already started to implement OCM as well and that our friends at Seafile also want to join us. I'm looking forward to work together with the OCM-Community in the following weeks and months in order to make our changes part of the official specification.

I will write a more detailed article once we have a first prototype of our implementation. For now I want to share my presentation [slides with you](/data/slides/CS3-2018.pdf).


