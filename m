Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154059;
	b=v9lEDSh3U4S6uT8L7zbIY+IdC5qUBSu3fTW+TLujnDT1l+dgFBT2ZAe5cgQvP63SYTsF
	 oOzw4/sR91IzqVTPFG01maoh+Z2NsTDbgHiLDC0OOk1wYdpaBftfWLg45frRqxD9kJfF4
	 KoXWjkLjevMm7M1aw/lxFgBLjnh0ECGGhY8BawgvDcg5jUA7gP1ylZhoEOeY2yAgDjkAc
	 mbhlpbQzFOwqUUi4fkkwoSQNqxP7n2Qu7PJ16loq6A/m5zXIoTmqHvfkk6gCYL559oocS
	 fQGKG4c7J7mq2VL4vhRitzX+U+7P6dckN4fel15cuTGEViqBw11HhPgNEpwKmlh0p8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154059;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=Fj9LHuSbNowcmOZ7IfZVOygEkcQzJ5+4n55rcM50/Vs=;
	b=TVUrajWkFfv61fMVkG5MINM/7Qila/5n5alTwIPFRmiep8roRAgNidk0f5466nxWBX1Q
	 3Wx6cc51a/a9B1PeGrc7DYmpJlDq3gjgvDcgHJPcjISuFyEMh+HsrJprsOBaDEj0K7EC1
	 etqP9Qy2qPr9AGeWOZgknoq9TR/SrzOtI6OzQGHmM1kTXDk4df2MFYre5j+k2By7Y4V9G
	 WUaCeTf5CRtDecFznMSLrnmHMdPf80a6wDI3ynVQMgYnxvho3EMNxiTQnlrajqs34iHju
	 cq1KiGQlP43aBak1jy8c1s1TfX0dmo/s/lvB+HH6BKDn2hrJulRnV/zfO6im8CzT0bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="YDseF/GF";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BE7606A31D
	for <virtio-comment@lists.linux.dev>; Sun, 13 Dec 2026 09:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71BE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YDseF/GF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797154057;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Fj9LHuSbNowcmOZ7IfZVOygEkcQzJ5+4n55rcM50/Vs=;
	b=YDseF/GFY0M67vCHJALJ+nVd0brv57PQZJTYgkMbb4DdOXJG47Q9BUSH42U4n7YQ7E5Xgr
	7c169qkvBUM11fg+JZUBvAvGlNJsM9XCWXoqhoR+iJhEn3LPexcRPAbt9UrfOPzFpmwjTu
	t6EYgvrqZFgchOYmPaOQLh9q3VpX+Po=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-27-V8U_VLxsPMOdBpOCDle5Zw-1; Sun, 13 Dec 2026 09:27:33 +0000
X-MC-Unique: V8U_VLxsPMOdBpOCDle5Zw-1
X-Mimecast-MFC-AGG-ID: V8U_VLxsPMOdBpOCDle5Zw_1797154052
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4915ba023d4so1257523f8f.0
        for <virtio-comment@lists.linux.dev>; Sun, 13 Dec 2026 01:27:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154052; x=1797758852;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fj9LHuSbNowcmOZ7IfZVOygEkcQzJ5+4n55rcM50/Vs=;
        b=Er//bLamws6CS8Jav2gMOYtgfGw4YwPbB8hM4G8Nlmla5KrE0xACB4FTRib9Ezriq+
         qnX7gswbMupjg0OYxwN7bXpGO/6BlIJ58ITZ7k5DNXBxXgYdNG7k5nQSgEFqcSJP4uMr
         rjNQDKHpFR5otoKZlWOomE2VatFfSNP9XrTaR0VTlKaLcarmp0d72kLsI9O6EgJ6PaWQ
         nAOnJQQplAkTzu67wWverfVPstkQDhPZX7WK9hsBky5Vj8Qk8eWYDzmkD7tW6XwEQp84
         JoTlYiCeWnWd6CxlwVss1RuqjYQUHeqCNS7IWrZah05Kmj9bY7avR0ozFut+jKwe/9pp
         eISA==
X-Gm-Message-State: AB4q+uH4jg0ynxj25xe2lKUyA3jUx/6hTPfaWj44GEdC7yPLKd0jyD5P
	q3SpG+3NIvVLRPQsJ8vwMdkshcQFIvP42e3qhVk8K7b0ZUEPF8ba827U9TJEMhK5a7IyG8xi+qW
	/iDuMXkOtNw+3+XILMLo618vwUOx9W9oB6M3Ti+DhN4e4DL59Q0XEO+zpBc6kmUTiaJ4o
X-Gm-Gg: AZFdTZcGMB8HBW9hR02VrvHZ3stk1swnlAlsgVanloH2l0rdgpzaxfFx7sa69B2IBgJ
	3Z9UfTI+LNDaYQWaJGYateOED/6aIV2ptKPCRfc4eefz9/J0enSvgkTMcQ2ET+Y4vjo5uh0Gtp9
	AjMf0Rtyr440CFMvOtmR3vNp8dNcwbK1uqHvbk1/nJWfS1pGjevywq9E1+7+uH2G/mr/mxYeRIQ
	1tmX2uVqYqR/yVTIfemtb/QGTEVF+GjqLMq6NYKferJTAFdKFxZkiRBwL5/72cIoNMwUhSkRKy4
	14A81KsnyYG6MtX64Uj4qajKSKwTg+p1uiT9QCoBjUrFo3LSRpp7H+Zwth7KtIdxUcVTy1j3JnV
	f4/fcv9CZaFNuk8ga3tDhDouUG1N+z3FWAi8miibHtQ==
X-Received: by 2002:a5d:5850:0:b0:48e:88e2:fe6a with SMTP id ffacd0b85a97d-4e4e8475487mr6421498f8f.49.1797154052181;
        Sun, 13 Dec 2026 01:27:32 -0800 (PST)
X-Received: by 2002:a5d:5850:0:b0:48e:88e2:fe6a with SMTP id ffacd0b85a97d-4e4e8475487mr6421467f8f.49.1797154051623;
        Sun, 13 Dec 2026 01:27:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ca88sm2840188f8f.35.2026.12.13.01.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:27:31 -0800 (PST)
Date: Sun, 13 Dec 2026 04:27:28 -0500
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
Subject: Re: [PATCH 2/2] virtio-vendor: Add device specification
Message-ID: <20261213042718-mutt-send-email-mst@kernel.org>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209104707.5845-3-peter.hilber@oss.qualcomm.com>
 <20261209162430-mutt-send-email-mst@kernel.org>
 <axqv2KtvudbbC5q9@QCOM-LDTZRie9bq.na.qualcomm.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <axqv2KtvudbbC5q9@QCOM-LDTZRie9bq.na.qualcomm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5K-5yVzEL3XOoksRpK5qKtAF6duHgYJ1N_nwylcYa_s_1797154052
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 10:12:24PM +0100, Peter Hilber wrote:
> On Wed, Dec 09, 2026 at 04:30:33PM -0500, Michael S. Tsirkin wrote:
> > On Wed, Dec 09, 2026 at 11:47:07AM +0100, Peter Hilber wrote:
> > > diff --git a/device-types/vendor/description.tex b/device-types/vendor/description.tex
> > > new file mode 100644
> > > index 000000000000..9a37391ce58f
> > > --- /dev/null
> > > +++ b/device-types/vendor/description.tex
> > > @@ -0,0 +1,21 @@
> > > +\section{Vendor-Specific Device}\label{sec:Device Types / Vendor-Specific Device}
> > > +
> > > +The vendor-specific device ID is shared by devices whose device-specific
> > > +interface is not defined by this specification.
> > 
> > I am concerned about several conflicting uses of "vendor" we already
> > have in the spec:
> > 
> > - vendor specific pci capability - where "vendor" is virtio
> > - subsystem vendor id in transports - identifies the vendor but device is standard
> > - vendor id in a bunch of passthrough devices such as input
> > 
> > so adding another one is not that great.
> > 
> > Hmm. So maybe "unspecified/experimental" is a better name? Or even
> > just "experimental"?
> > 
> > 
> 
> Our first use case is not experimental, so I would prefer
> "unspecified/experimental" over "experimental".
> 
> The recommendation in the "Creating New Device Types" appendix could
> then point to this device ID. So far it says
> 
> 	Meanwhile for experimental drivers, use 65535 and work backwards.
> 
> which doesn't seem practical for the PCI transport.

Right.

