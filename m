Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437745;
	b=laquxdTpgB6NjT/TMGr8Ei3unDvcPWjaSbVH8ClCWDoCR17/UiFX6E42NAmzQc5VTMqJ
	 2//DnPgynOIv60O38rtEBBn9VMDO2U9zTFajvPG3Sk402E67sv8DhG3NeDSGPgzkep8PA
	 /bfqNDEXmOoeFPtitTM1iyes0B3f68BiKYbVGJ/BdCEMmdOVTq+BBii37bPLmeNgc8VVJ
	 sN7zGT6HdaWtiHbVoVSQ/mdnckxhtC6HZ2/Mwixrc3lJAkr6IMnsKPgfpzqQTmYFYJ723
	 0JwgLoN8eh2uDzMbmXCnAv8tIcx4IqJsHWkhc5V8kEXP5n62q0Ksyrt30VhEbUjD1tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437745;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=v/73FVi/4NTTDJemeiFxrqqnRiWJN3bpKIB7hEZKrD4=;
	b=mX6BkqPjUeZ+R6A8Y0ZLswMz4YfQZvPEXaRivUhxwNQy5UP50auhPPFFwEdMYDYZ5ZPg
	 ll3S+InL5IvHX2gw+UIalNY1fngR8Uk8uvXJi8oggnAXZj+XQ6w1Pc/ztgwQy/e2dR95B
	 mgxAxThUaq0nFP0j4vUeKK5HKMTKoC0XwFUNos/oGBU+Ths6d0q6Mo2djQZ/GjWgsp94X
	 2HYBAXugnr+bjvUaoevWcHVHl9a2n64JhP3xi6UBC+92mC95d3629aOfIZahP4EaFpQus
	 XntmNd4w11aRoQ9F4rI0vA3yTecbuTkTRe01QTj7I6iUd8F8UwGaduIlrdN1iMIab0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N3Y6BbmQ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B749A606A331
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 16:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B749A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N3Y6BbmQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797437743;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v/73FVi/4NTTDJemeiFxrqqnRiWJN3bpKIB7hEZKrD4=;
	b=N3Y6BbmQAr7yKGo2wDdRBZSy0oZszYmMxsvvoPn0wOQJz29G8YPCTF1GSlDblLYmfAXbBM
	xFKFsQrcvBRYilV6YadJEJ22ECVEPXyQrmRwaN4za+sqzr4TJBdh23V+uF/366LOI91AIR
	SxZOUC54XddwH39TIiPw4SuaVVXaEwQ=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-283-wLDZIHFcMB6muciMIo4S7A-1; Wed, 16 Dec 2026 16:15:41 +0000
X-MC-Unique: wLDZIHFcMB6muciMIo4S7A-1
X-Mimecast-MFC-AGG-ID: wLDZIHFcMB6muciMIo4S7A_1797437740
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a204f135ffso14453625e9.1
        for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 08:15:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437740; x=1798042540;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v/73FVi/4NTTDJemeiFxrqqnRiWJN3bpKIB7hEZKrD4=;
        b=n4DE+Z1nBAze42856zMmslpsvoItHK0yzcmidcanA1yR9GhiANcswA/oC+NmruNFdd
         OEFitJgj8St8ESpLAMxOrcWKrCqe87d/tsbCt1cCDW+bZSu4aI16ykZq45CxHNfaSXsu
         yMww4SgthfwT4DbnARjx+HVakdCi4Ue1SY4s9EIinbCKHoRJffMksIRRGUIKT4TzDJyG
         okvwgWuFFk4qI4G9KVuo7e34QkMr7jLSVh80Cwxdimk9SElvG6HhF0fCP0BSrSGVJ0iK
         fZU2BOB9D9XREu+5erSMMRnunDeBxWpFi4u3wgbw2F5Rh07MRYwJDrkKUsYG3c92fU9W
         FyDQ==
X-Forwarded-Encrypted: i=1; AL+hErHUS+zswQh3wfOl5otgbi7JQBIz89TI3NjP2zTkk/qNn/vpomF9dpfRAUzoHa6EAASaZ2tCpJbYZdodBaML3A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHPCWMl+FP2LFCtohBvivXC38AyJSZJbP5GSjYHxiyyBCVJ0q7Q
	MrGswOlRjpQBmZnXvCQXrypxHZFl/94ESnpWh80xs+2smh+bdIXsR3lYkRlJNfTkcD6HZcRzRJG
	SQi9ZtHw6ZpTNRekO0FlWDFKA05S8dAiBLK6OmZ+hpvzV49O1QvNGDxPSWpjXNbbINN3v
X-Gm-Gg: AZFdTZcpI0hJBl+p48pGaGfGbRRp6bDX3bJc3fIjqaomyrenZRwi61CyVwZy7VPPAmI
	RXAJzhcR3nMU2xE/SNhr6euxJBWDsiygvv0e50scwOd/wN3eTY+gh2aQqLwkZK1XQTn3dzq3KiL
	1Vgc8ro+7rGsBwF0z+4FpEZ1fZbyh7RrNVFr7/qVLFjBQac0IDTUvoa3gjb3oUbclMIfNxRiWio
	gOUA95hcXjdPtPw7J1uwL9Vd18mRW428KqQTquHaJsADGpMFmTbrFJjVEJDihS6YQnEksJqVnHP
	+JEt2IciIrjYboL6dzMsad7qb7XhHCyCboHMQp+s3HrqtWopxJJoTkaPSZDp1g9N4avxHoi+PCA
	rO2IksvX+IB77McLDMhZi54RCyPQipTeZDtmDos72TkM2dZOzJHBH
X-Received: by 2002:a05:600c:4f45:b0:4bd:97e8:ff39 with SMTP id 5b1f17b1804b1-4bd97e90053mr20953675e9.27.1797437739189;
        Wed, 16 Dec 2026 08:15:39 -0800 (PST)
X-Received: by 2002:a05:600c:4f45:b0:4bd:97e8:ff39 with SMTP id 5b1f17b1804b1-4bd97e90053mr20952325e9.27.1797437738383;
        Wed, 16 Dec 2026 08:15:38 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b546fsm176072185e9.12.2026.12.16.08.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:36 -0800 (PST)
Date: Wed, 16 Dec 2026 11:15:33 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Peter Hilber <peter.hilber@oss.qualcomm.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, virtio-comment@lists.linux.dev,
	Cornelia Huck <cohuck@redhat.com>,
	Demi Marie Obenour <demiobenour@gmail.com>,
	Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
	Parav Pandit <parav@nvidia.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Matti Moell <matti.moell@oss.qualcomm.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Trilok Soni <trilok.soni@oss.qualcomm.com>,
	Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] Add vendor-specific device
Message-ID: <20261216111340-mutt-send-email-mst@kernel.org>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209211224.GB82825@shajnocz.csb>
 <axp6HoPmvBaWgfHc@QCOM-LDTZRie9bq.na.qualcomm.com>
 <20261211213841.GA813336@shajnocz.csb>
 <ayJjOYF0QyWtAF4q@QCOM-LDTZRie9bq.na.qualcomm.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <ayJjOYF0QyWtAF4q@QCOM-LDTZRie9bq.na.qualcomm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: blQGi7RJ47OmWn8QpanI8PqS6KEWmxN_yx9PkWDrpmE_1797437740
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 04:40:36PM +0100, Peter Hilber wrote:
> On Fri, Dec 11, 2026 at 04:38:41PM -0500, Stefan Hajnoczi wrote:
> > On Fri, Dec 11, 2026 at 10:06:32PM +0100, Peter Hilber wrote:
> > > On Wed, Dec 09, 2026 at 04:12:24PM -0500, Stefan Hajnoczi wrote:
> > > > On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> > > > I'm not against the approach in this patch, but it's a middle ground
> > > > between the an in-band identification mechanism and a completely
> > > > out-of-band approach, so it would be helpful if you could explain why
> > > > the approach in this patch should be chosen.
> > > > 
> > > 
> > > The original intent was to keep open the possibility of using a UUID in
> > > the configuration space for identification. But as written above, I
> > > think it might be more acceptable to use only existing in-band
> > > information, the Subsystem Vendor ID.
> > 
> > I'm glad you're investigating in-band options. That is where I hope this
> > will land. IMO the advantage of in-band identification is that it
> > eliminates the risk of problems when multiple vendor-specific devices
> > have their own probing mechanisms, which may not play well with each
> > other. It would be nice to have a standardized way of doing that.
> > 
> > Stefan
> > 
> 
> I can add requirements on exposing and matching the Subsystem Vendor ID
> for the MMIO and PCI transports (where the ID exists), assuming that is
> not considered too prescriptive on the "platform specific" behavior.

We can ask them not to bind to the generic id, at least.
And explain this is to help multiple experimental drivers
to coexist.


-- 
MST
