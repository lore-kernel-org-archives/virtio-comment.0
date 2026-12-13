Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153996;
	b=XcAGtOmNraB26yvGH6U9PO1UqHpAGzvd5F8fupUm9SSDZgGsV36weDLTd7cny6jon1Ne
	 J4F0IgvBJX+QI7YACu5mtz5Y0ZvWBUhlvZwfTejIJB9ieQTYzu8pySR8P1IoB4HHr+Cig
	 LJiyggLtTdlzyT64n4sQqAV2Eqy2W8I1YRCRSsiybvL1DCsERibQdELr0UmggPjDWu9GP
	 QZ9hU3iQlc7BIHb0zFqa4fZinZLIXW2PO2tcy4GQkp1kmuVFcuQBVReb2rS9fsn++e6zq
	 C/RoVIRCkmq0GINKzzdsE6D/KPtrF8vbap4bFGQMxhOpNTW/2f7/qE9S6VXceNaB+Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153996;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=tAZyYpV3tVTLGY98eC/3cCuHSxJflAqVAjd2fcZJDGw=;
	b=KTNvA14hU1q3Yuvja1SncTZmy0DPjUbObrjvCqo8bzDRIIqwjlx2t1go2F3aNgQZ+lHL
	 6h+h55zIEfw6VJI31AAQbkFGTOxiq+EiJmMxAjyCN3aDmsT+KDAP4eSAtqeZZyw9/Q2Iu
	 06CuZ3BEM39zEDJ5XphreuiSiiip36PMKT91OodOL0Qw8zr5zX7wuZj5F5qL1o9hRwJW2
	 /cE1qJN9xzliYoRhPFPPz1xhgUQTU6f9OwhJMWkioVqAhCt6hpvsMWVCXlI7im8Tj9fqU
	 4zAXJ/FLEDObyuYpkrGIgA2cBajnXBmLh/7QPfgK6iks85TvSCFQiaJ8WudjsxfurCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SEIzIhcQ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBAE606A31D
	for <virtio-comment@lists.linux.dev>; Sun, 13 Dec 2026 09:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BBAE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SEIzIhcQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797153995;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tAZyYpV3tVTLGY98eC/3cCuHSxJflAqVAjd2fcZJDGw=;
	b=SEIzIhcQSNnzP3JUXztdtQKT6idR3T0hzNHwXPuShJd4nTv4UhqnIyxa6H8WzeUPXM8/yr
	aINEM3LeFnkFr2opSP4tZX2NUTcj/XsCJrz4N1FMj2DbOunBKd97Jc/fnI/wUqCS3e918g
	judHpAafPaty99aEz5mwJcvk5jxWqbQ=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-574-1f4l0QhaOXeqomMSCw2-Dw-1; Sun, 13 Dec 2026 09:26:33 +0000
X-MC-Unique: 1f4l0QhaOXeqomMSCw2-Dw-1
X-Mimecast-MFC-AGG-ID: 1f4l0QhaOXeqomMSCw2-Dw_1797153992
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc2ca01c9dso13854905e9.2
        for <virtio-comment@lists.linux.dev>; Sun, 13 Dec 2026 01:26:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797153992; x=1797758792;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAZyYpV3tVTLGY98eC/3cCuHSxJflAqVAjd2fcZJDGw=;
        b=TVKEEtEWKQ4/gYhzqe7vrQJYhbiZg/YuFyD04EP8pIIkjcLnp5J7pGbEFvKh2nQ8Ff
         sWmb2YmbJOyoNu6puDz9nqQN/iozbzHlUh1sdzP8ZcK/GwVjiVnqag9zg3kcBTrs6GLz
         JPbWlKA8QWIZO56xEOCMlBORTJO4m5kmsZSAHMVxYaFYw82OSnvRSoAz6kmDQlawodzL
         zUxnhxYv/XG2gEZvC6MR+J/mCytjPhF2F8t4IxL6sG5dF6sw+zIK49zGsWY6YmwPyj06
         +a2Tg7cd2zH0PPZOnREZUssDiFj9pX2bMcLv3aFF485KnqGxy62w5SQNJR7unNl1xntu
         WuYQ==
X-Forwarded-Encrypted: i=1; AL+hErESEMP34h2b8LLB/erineyT9lNKdDR5vzBYCKgXQQZJ1ERzGOXiPioy8SB29yfKM+r0oWgf5j/fz9AnlnImog==@lists.linux.dev
X-Gm-Message-State: APuU4Z9zx2R/wajhqwOWhNp7YARbpG33XhVuZUObz7IAGYy6u5HoJscu
	7nV/zxUPM4SRm6qAQrj9Ta6OcvGpoma+4w2xmYPLVZiCcPcJNa5qb5pyNxtli9vNL5da8H9VCor
	z5b/QjdswqRh/AgP/IQmYLwzTjvoRIUBvW0k6mNCZMCppYGlXEEcM3O6a0mEsymrE9Nt8
X-Gm-Gg: AZFdTZc1WlAtP2Jv895EEh7m/JNtbc5m8JoLD68jg+xR6oCl8ZmpjmKABKIIvzx8w50
	RaQceRkBvL62HcYHme8XTc57V3e6C4EOiCDfZLI/hLS+0tQxXVRucdL04WhkL45bdUOqbARCO+L
	IwMLoezhSd2eSrtQs41TPNOXc9LikvvNfSAr/amN3ALm8eU2aHDo83Qnc1rMep/bOGLZAY1k5lX
	hX5tJgY2unbE2mRaIIXhhRW7BWIx0KmvcsDYn+m8KZ5xjtl10cInmXlmjtD5n3xAl/MuIesGo29
	yQ3aw0Jsd2d/ZIjyAYBYnAtJxVoMIgzuMnqxZagg9OiZDxunO2gxSdFfwxS4rtUEIxTcdx7hTJc
	VnafY/brFnmzo20eS319sc+8hTrVxsV0LeQ9fvYJ1hg==
X-Received: by 2002:a05:600d:82e1:b0:4bb:ac7a:23f7 with SMTP id 5b1f17b1804b1-4bc368c580cmr55373855e9.26.1797153991613;
        Sun, 13 Dec 2026 01:26:31 -0800 (PST)
X-Received: by 2002:a05:600d:82e1:b0:4bb:ac7a:23f7 with SMTP id 5b1f17b1804b1-4bc368c580cmr55373405e9.26.1797153991087;
        Sun, 13 Dec 2026 01:26:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d73adc9sm2738404f8f.58.2026.12.13.01.26.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:26:29 -0800 (PST)
Date: Sun, 13 Dec 2026 04:26:27 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Parav Pandit <parav@nvidia.com>
Cc: Peter Hilber <peter.hilber@oss.qualcomm.com>,
	"virtio-comment@lists.linux.dev" <virtio-comment@lists.linux.dev>,
	Cornelia Huck <cohuck@redhat.com>,
	Demi Marie Obenour <demiobenour@gmail.com>,
	Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Matti Moell <matti.moell@oss.qualcomm.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Trilok Soni <trilok.soni@oss.qualcomm.com>,
	Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] Add vendor-specific device
Message-ID: <20261213042135-mutt-send-email-mst@kernel.org>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209094445-mutt-send-email-mst@kernel.org>
 <axmD1uI882pcIQFJ@QCOM-LDTZRie9bq.na.qualcomm.com>
 <SJ0PR12MB6806E743C3319FEB8D231E59DC542@SJ0PR12MB6806.namprd12.prod.outlook.com>
 <axrGIx3pEgAW7OMY@QCOM-LDTZRie9bq.na.qualcomm.com>
 <SJ0PR12MB68061A2AB63DC81EC2CF36E8DC512@SJ0PR12MB6806.namprd12.prod.outlook.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <SJ0PR12MB68061A2AB63DC81EC2CF36E8DC512@SJ0PR12MB6806.namprd12.prod.outlook.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 2j8tIpiOssnKd2gzgL8Q_z5mnn4SgsV8RzvwqO4i3Fk_1797153992
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sun, Dec 13, 2026 at 06:37:22AM +0000, Parav Pandit wrote:
> 
> 
> > From: Peter Hilber <peter.hilber@oss.qualcomm.com>
> > Sent: 12 December 2026 02:40 AM
> > 
> > On Thu, Dec 10, 2026 at 02:36:22AM +0000, Parav Pandit wrote:
> > > Hi Peter,
> > >
> > > > From: Peter Hilber <peter.hilber@oss.qualcomm.com>
> > > > Sent: 10 December 2026 12:06 AM
> > > >
> > > > On Wed, Dec 09, 2026 at 09:45:36AM -0500, Michael S. Tsirkin wrote:
> > > > > On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> > > > > > This series reserves device ID 52 for vendor-specific devices and adds a
> > > > > > minimal device specification for them, as suggested in the discussion
> > > > > > of the QPSFI device ID [1][2][3][4]. The series supersedes the QPSFI
> > > > > > patch [1].
> > > > > >
> > > > > > The Linux DCP display driver series [5], to be updated, is planned as
> > > > > > the first user. That driver is intended to be upstreamed.
> > >
> > > As explained earlier few times, putting non virtio device as virtio device is not making any sense to me.
> > > Please write up the motivation in the patch on why virtio community should take the burden of reviewing vendor specific changes.
> > >
> > > A proper vendor neutral virtio device should be added.
> > > or
> > > non virtio spec to stay in its own vendor specific spec.
> > 
> > Hi Parav,
> > 
> > the idea of having a vendor-specific device is to allow devices which
> > are not standardized, without requiring each device to reserve an ID and
> > without using unassigned IDs. 
> This explains how the vendor specific id is used.
> It does not explains the why part of the question.
> User can always use a random unused device id for development purpose.


Ugh. And run the risk something developed like this conflicts. That's
probably annoying.


> > Such devices should be able to reuse the
> > common, standard parts of Virtio functionality. 
> 
> > Non-standardized devices
> > already exist and some have reserved IDs, e.g. NitroSecureModule.
> > 
> It was largely a mistake. Typically, the id is reserved with a forward-looking statement that one day, the interface is standardized for which id is reserved.
> As opposed to that, a vendor device id is completely opposite to it, indicating one does not want to standardize.
> 
> > Individual vendor-specific devices such as DCP would stay out of the
> > Virtio spec and not need any review from the Virtio TC.
> > 
> Not sure what DCP is. In such case it does not need any inclusion of vendor id in the virtio spec.
> My guess is, it is OS specific export symbol problem, where OS drivers may want to use some existing code to cook an own device.
> 
> 
> If the community does not have any interest in defining type specific extensions, 
> I am not even sure why to use virtio at all for such device?
> Is it to use the virtio transport infra? What prevents its usage anyway?
> Is it to reuse existing sw drivers?
> 
> if this is the motivation, I think this needs a special majority voting as community.
> and we should cover two aspects.
> 
> 1. reserved vendor device id with ability to define a specific vendor
> For PCI, I believe, its time to shift to the class code already. and we should standardize via a class code.

This gets floated periodically, but it runs into the fact that
OSes do things like look for net class code to device where to do
net boot from.


The gain seems negligeable.


There's an alternative proposal for "generic vendor id" or something like
this in front of the  pci committee. Once that comes out, we might be able to
adopt it. Maybe review that, if you have the time?



> There was offline discussion; will propose here to bring to community feedback.
> 
> 2. allow existing devices to perform vendor specific commands in admin queue, CVQ or allow modifying the existing transport structures.
> There was proposal few times to improve the current issues around cache efficiencies, dma etc.
> 
> It does not make sense to have only vendor extension for new device type.
> It got to be all inclusive direction.

Indeed, if we want a new transport do a new transport.


> > I will add this rationale to the cover letter as well.
> > 
> > Thanks for the comment,
> > 
> > Peter
