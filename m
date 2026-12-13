Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154577;
	b=xh3xOVvgESOOeg3dBxFF+IkmxxfAFUeu4M7Ee/9DPWafgZBrb+Tp2br9lbjIfsNwPxrW
	 r5/YnCOYzPL73L9wUXWC4uL0/zHRV+aGlki2gNpL7jMqET2606a+hpO55ZySc5iX+FBJI
	 Ol2ivI6nz6UP/eDeIOL3a0JMpS+qnkOEE954ucnBOIoxBwhG2k7kSBtKUb34qi6odtkS0
	 QWJCrN81jN0T6Q99PWqKAKhKyvMoeZYNfe6wXRGHi86Qs6gvYnLSB637iSqdAW/MpldmU
	 yDWj8cNIC/c6ZB9ykWzSdePVJf6w9urbBy4VQFlSezSa6N4xPFd48pBnLwyy6SXyQ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154577;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=91C9f5t3ZSokbvxm7cpF6x2ZN2zYwwe366xxHzzOKmg=;
	b=f+Ce2WlueRDymlAjZrHQicE/MroTEUNXWWzvUO3gK8BYw9cHSXaeHtzuha5O7S6H2BV8
	 1TPsWvhySw9RtZHSBcBhUvM/4Gh+zx2y4DbP981Vu/UeO8kHfM/PEOvHq0iopMgAEq3L5
	 Fk5A4v//FQBB9fqItGoKSFQhFL+zIdMb9cFQsAhTVfOHqrAZZbA8meAsa+XjUMT49BnEy
	 Aa4gkP5eeb/b/HjswyqqscB1uC4BKkJDYwMFlPK5y6m1VbFfm2k5zN2Dp5R+Rl6dm6g2p
	 4+a5cgjJ0rOGCqHGCKOauN5KgCj07oG44bYJjCtUbvjanDtJ0zfIdYrbBVz7Y4xhIsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XkClQrki;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D4E606A31D
	for <virtio-comment@lists.linux.dev>; Sun, 13 Dec 2026 09:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XkClQrki
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797154575;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=91C9f5t3ZSokbvxm7cpF6x2ZN2zYwwe366xxHzzOKmg=;
	b=XkClQrkiN0bNwI/ZTjWc0iAawzs+ASPIeqIqV1IDTGOp2GdIckwmBLZ1+icdBi86WJI2jC
	MwH1Fp9w98SO7Y8M/rtsWKdwo0/yl7/4+pIDQ3/Je/TI25XnZnYZoPlcbItaYDYzuqEn1G
	+EzM2QSa60mvDtiE24DEn+RO0AY1PRc=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-369-xaFAMwy2Oie0uP-pY82-aw-1; Sun, 13 Dec 2026 09:36:13 +0000
X-MC-Unique: xaFAMwy2Oie0uP-pY82-aw-1
X-Mimecast-MFC-AGG-ID: xaFAMwy2Oie0uP-pY82-aw_1797154573
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-49953abe51fso23516325e9.1
        for <virtio-comment@lists.linux.dev>; Sun, 13 Dec 2026 01:36:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154572; x=1797759372;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=91C9f5t3ZSokbvxm7cpF6x2ZN2zYwwe366xxHzzOKmg=;
        b=MAUlQjbMWtjFg64VbDbGsSeg8p5Zc7VckpbYwt3/vBN46g7iDQSlAjmg8N/MIhX8Og
         hiMaEY7Th6D8YeMovNpv3KpWFRf6Dr0loozkJLZ/GgfluHsWrJewAJPoKLycpNYUfske
         lrfJLmgEX4osqyzaZNaBuTLwZLuMBZ8+DVDxPOg8tA9a1dYdNxgslDhmKaUed/EoPt3h
         Dpystl3Rf2TxWeXWljcR5hsuIQnwARw687BUp/Mu859ZXDM2daWBUCToQgOWPCx29YhC
         rQFQ+kYuBbdlXLAh7WMsNSblMkTqtHsrdKaWDv8t6LQnCpW2C7+OxLpJYL8BqAEUcQnT
         T3iA==
X-Gm-Message-State: APuU4Z9gNsqHnQ0SZlVdmMICYy/HKivZcaA+C7f7VxtZMziYAlza0xYd
	kqYpXEbHwUNxO9G3HiDnBAGc9Shf8gSr9ddTjCIRQAyRYvWQCxqnCLE44F7g2kyWK9nZjkgFDFI
	kzw3rqfE9/1FO1MP+lV626i3FmiyM+b2rfz8mBm2Z1d3RTgCUo58mwy0wN1mE6N4mlJFG
X-Gm-Gg: AZFdTZf/Vqkptz4JoKC1YmSiq5+iQOcwe4nOSLWmpKN2FlDIMcY9JAeb0jBOfpzHqEz
	FSRGOTE5BjNvdKU5FyDD72N6l1BH2b2G7EaXVtWIfu7KjNWgXB7UkRtKBy/bpacr5XM8pIIhCw9
	L2eNWB+d44r9xjEYh2uxmRn6brtpe3gOJLgaN/tqondT3A7swdDa+ym5oqEFLqI2na1vaM8Ab1k
	clMGydM+ru3kk1VqmL7JvJGa2rDZGv4w19sH+9xWYm1p8mRpcM74Nlyv7EbJ4ka3SFl9JbykZAU
	U9nN6iuTwlQvAB7R9xCfnmqa9A59Ccz9TEsanbu9YY2UqyVyZuTJC2SiHivhKqsSnUdmedQyMV5
	8ZTawsD5d1FXKvR2Ubf+GfOaWz8KEXlEfj+Pfc6HppQ==
X-Received: by 2002:a05:600c:b8d:b0:4bc:aa2:3079 with SMTP id 5b1f17b1804b1-4bc367893c8mr55848745e9.0.1797154572500;
        Sun, 13 Dec 2026 01:36:12 -0800 (PST)
X-Received: by 2002:a05:600c:b8d:b0:4bc:aa2:3079 with SMTP id 5b1f17b1804b1-4bc367893c8mr55848435e9.0.1797154572022;
        Sun, 13 Dec 2026 01:36:12 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4a86fcsm178305835e9.10.2026.12.13.01.36.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:36:11 -0800 (PST)
Date: Sun, 13 Dec 2026 04:36:08 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Peter Hilber <peter.hilber@oss.qualcomm.com>
Cc: virtio-comment@lists.linux.dev, Cornelia Huck <cohuck@redhat.com>,
	Demi Marie Obenour <demiobenour@gmail.com>,
	Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
	Parav Pandit <parav@nvidia.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Matti Moell <matti.moell@oss.qualcomm.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Trilok Soni <trilok.soni@oss.qualcomm.com>,
	Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] Add vendor-specific device/
Message-ID: <20261213042750-mutt-send-email-mst@kernel.org>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209094445-mutt-send-email-mst@kernel.org>
 <axmD1uI882pcIQFJ@QCOM-LDTZRie9bq.na.qualcomm.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <axmD1uI882pcIQFJ@QCOM-LDTZRie9bq.na.qualcomm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: CBidhCJzwDUIQvuzHHZNb_I9_ChTotz3M9fH4gaejo8_1797154573
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 07:35:35PM +0100, Peter Hilber wrote:
> On Wed, Dec 09, 2026 at 09:45:36AM -0500, Michael S. Tsirkin wrote:
> > On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> > > This series reserves device ID 52 for vendor-specific devices and adds a
> > > minimal device specification for them, as suggested in the discussion
> > > of the QPSFI device ID [1][2][3][4]. The series supersedes the QPSFI
> > > patch [1].
> > > 
> > > The Linux DCP display driver series [5], to be updated, is planned as
> > > the first user. That driver is intended to be upstreamed.
> > > 
> > > As the device ID alone does not identify the interface of a
> > > vendor-specific device, a driver is not selected based on the device ID
> > > alone. Instead, a normative statement requires that the driver identify
> > > the device by platform-specific means before setting the FEATURES_OK
> > > status bit.
> > 
> > 
> > There was a suggestion to use 0, can you pls include a short discussion
> > of why is 52 preferred?
> > 
> 
> I will do so. Device ID 0 is not used because
> 
> - the device ID table designates device ID 0 as "reserved (invalid)",
> 
> - the MMIO transport uses device ID 0 for placeholder devices, which the
>   driver must ignore.
> 
> > > Requiring the identification only before FEATURES_OK allows for generic
> > > code, such as the Linux virtio core, which currently resets the device
> > > and sets the ACKNOWLEDGE status bit before matching a driver. Unlike in
> > > [4], the normative statement addresses the driver rather than the
> > > platform, as the platform is not a conformance target.
> > 
> > So why not DRIVER? Seems more logical.
> > 
> 
> I would prefer FEATURES_OK, which would give more flexibility to the
> driver. After setting DRIVER, the driver can read the configuration
> space. This would make it easier to distinguish vendor-specific devices
> from the same vendor using in-band information.


There is some confusion here.

That's all vendor specific stuff.


Please stop trying to specify how vendor specific stuff works
the whole point is to leave this alone.

All we care about if a vendor specific driver was found or not.
If the vendor wants to go wild and try a complex driver
that pokes at config space then loads pieces, its not our business.

> 
> Drivers of other vendors can be kept away from the device by
> platform-specific means, such as matching on the transport vendor ID.


But the device wants to know if a driver was matched. this is what
DRIVER is for.


I would also suggest you guys just use platform means to distinguish
devices. But up to you how you do it really.



> FEATURES_OK would also be consistent with the driver initialization
> requirements, which allow the driver, after setting the DRIVER bit, to
> 
> 	read (but MUST NOT write) the device-specific configuration
> 	fields to check that it can support the device before accepting
> 	it
> 
> and to set the FAILED status bit otherwise.


That also includes things like configuring VQs. There is also no
guarantee config space reads are side effect free. So - not something
the spec wants a wrong driver to do. If some vendor standardizes
vqs between multiple drivers, this is this vendor's compatibility
headache to support.




> Thanks for the comments,
> 
> Peter
> 
> > > This series does not define an in-band identification of
> > > vendor-specific devices. Such an identification, e.g. a UUID in the
> > > device configuration space, could be added later through a feature bit.
> > > 
> > > [1] https://lore.kernel.org/virtio-comment/20261021180031.7175-1-peter.hilber@oss.qualcomm.com/
> > > [2] https://lore.kernel.org/virtio-comment/d4a11a65-ebed-41c9-8482-cf0ec94dce79@gmail.com/
> > > [3] https://lore.kernel.org/virtio-comment/CAAjaMXZgKGWL0dJJSh74Pf20EezY8zPOsSg1aNkp_ssvXuP7BQ@mail.gmail.com/
> > > [4] https://lore.kernel.org/virtio-comment/20261022091645-mutt-send-email-mst@kernel.org/
> > > [5] https://lore.kernel.org/all/20261126-jshekhar-v3-dcp-v3-0-f1e9d7505039@oss.qualcomm.com/
> > > 
> > > Peter Hilber (2):
> > >   content: Reserve ID 52 for vendor-specific devices
> > >   virtio-vendor: Add device specification
> > > 
> > >  conformance.tex                            | 12 ++++++++----
> > >  content.tex                                |  3 +++
> > >  device-types/vendor/description.tex        | 21 +++++++++++++++++++++
> > >  device-types/vendor/device-conformance.tex |  4 ++++
> > >  device-types/vendor/driver-conformance.tex |  7 +++++++
> > >  5 files changed, 43 insertions(+), 4 deletions(-)
> > >  create mode 100644 device-types/vendor/description.tex
> > >  create mode 100644 device-types/vendor/device-conformance.tex
> > >  create mode 100644 device-types/vendor/driver-conformance.tex
> > > 
> > > -- 
> > > 2.53.0
> > > 
> > 
