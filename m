Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442879;
	b=UX8OWD00Pyov3zbPKE3DFL3N+oEch9AZeUf3xKtrZTkxI3rkoiADwIJKclI+aWoREBtt
	 bo6cBu8kYAOdTvGIE3NtyLTtXtANqU0KGWjvjUPwwt5lHkJ5S6csPRM5cGWegbAWjaVGh
	 JHhG0BDTemAgiYlJznab9QgHZFT5XgKp4HeLAJBkm68Tt5lqHYwrZI1UZ144fMKQoEqtk
	 uK0ImrFgzXPua6YTcVpLQs36hmSnRIfiY89ctB2/mGbr16k55oLEAk3euS5JPF7VfIpky
	 cQMQT6KqCgYzok2AjJFSj7s0vcp3eJ40rl+OC4zBk7NceuCTj0MKgjiNvgJSUNPX2/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442879;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=IOUwN3nB3lcoX1EST+n3cgVfTzJeUv3TiUUCyh5VfmY=;
	b=vqi4FKbMXr0KIMVAPCDyY47t678uEt+sNkWA997kXz/L09SLH3PIOcfei2nOKs/cd9ke
	 dDwvSqdWoyUJrGFJZEFsbN5xvNXtyZskQb2TkKgSAf/T7YqiJnCQ+HoJaqwjlqPBOQvtD
	 K0AQYmlYoBtUn6th7CHezyfIa6h/gSVbAGjYyR+Sp8pNX6lxG6eqp/rf7OOUPt3q/U19v
	 tyaORXGgJtJMobEWnJB0UX9rJ3ol9nYMMqNwDOj7x4MLfGlWhUTNmdN5YfuhgDLgJ68Xt
	 Cjq0fS1+53BJkdH9r5s0PTqCipmJPU1YCWztfgtCQ1m+q6FxYjDB9G0SxMLCN5pWfjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ThcX1SfZ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BAC606A334
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 17:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16BAC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ThcX1SfZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797442878;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IOUwN3nB3lcoX1EST+n3cgVfTzJeUv3TiUUCyh5VfmY=;
	b=ThcX1SfZgxth8yYCjoqxG6sEUbtmfP7SxThj3k3Clpj63PekfpwnkLeWz0rVugBjGcCXWf
	lv8Ve4oaZeqYJXWHNCkBu411EoviPHToYryRzU5jAKr/eyXVNOzzgYE2snWSTj8vCiJSnR
	/V8ruC0n7VnywZaM/XeII+3l8EgUyJA=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-669-uDMtvVxnPkmhIFYSxKAZWQ-1; Wed, 16 Dec 2026 17:41:14 +0000
X-MC-Unique: uDMtvVxnPkmhIFYSxKAZWQ-1
X-Mimecast-MFC-AGG-ID: uDMtvVxnPkmhIFYSxKAZWQ_1797442873
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so1440502f8f.1
        for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 09:41:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442873; x=1798047673;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IOUwN3nB3lcoX1EST+n3cgVfTzJeUv3TiUUCyh5VfmY=;
        b=ZvGIv+N45511F3z1Kj0ROSIzjcp/ZKdwK36iJ2b0wSFBcbmVXQtyCVlXdXOi58yHo+
         SeTugGu+SYktxwY11jL+UKLus8hC/hI1qR1VIObAntBSro4E5b9onjnSgXovgTE3QBUp
         jWLK4rmjTJys0emPDGsunye7O24u0+boojX5zQ7nCJi6IbxYFp+I9qu3J1jSxveHda8L
         sedYslpJGDDOUlRjKzzXQ98UT0AsJqx1NuxNtairIpfb/MeZTeZEzhpMpeQHES2UmqkF
         qPc/jc145UtUjl6JkNCdsNymc/s4NVpUVJn1Oj9COzqm+lMj54DqsO6RByN0p9J/PiUU
         TmsA==
X-Forwarded-Encrypted: i=1; AL+hErHOt0pN4puw5/MQPRCqUgTAiVefdyvBcngMZ8SX5s5p18rhUwhLKmldi4VjGakWMN33GP2UEUZHAQ8HjVwYKA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFILbmaYccGvjH7ThXkhyLiPY2BoN3myE+gE8fpn6fFsjqbsrRk
	JxtZn9b64Xf+HF9jkErBbVgacfcDfhCX/qY6f2cOtyLovKaQQl9Vo1TqxJ+njZO0IBWXTcc/PRn
	dST1lcVs8KOvnxYFVMi0fc7Cv4zLs/ZDg3xcQ1OSmJGhgwASRcsvCIZ9+SkQ9DuAgLsd6
X-Gm-Gg: AZFdTZctP/OpuwjERv/spYiCfmW7Nw8FBK+Cwi4ifQfwrTzqrHaK3rz5FZcLBHExDHe
	xYlCY+ImRR3tWrbQxUH9tw9mEle3mbWWLU96MulT7ydTygl7GSzk5QWxabnw4Q55Cknt6S8aKHB
	6Z0bbk0U8W4f3U1q27q4gzIJdWkMVbt7aBXY4hm8aGZtHdlcaQACCtMQ0TFuSO8xBJkY1Y2iGgJ
	VeRRJIivZsR89czOs6vPbVZ6rDd82C7iifH67zbp/42zgF86BZkmP8VQhTZJqDIbqa4NS0XFU76
	HdV3wHIJnUDp6tlGWVtwhiTqlmZjFIZ4ZyqtvnILUqEKBSZ0k61GdGW1yl0sQG/x/N7RyDpoDQm
	BTx0e5MjoWC4lEv9Tzb3rLx4EUbJbMfRkYgbwsjQMkOqANCYjzzmG
X-Received: by 2002:a05:6000:240a:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4ea5c0472e5mr7379986f8f.28.1797442873213;
        Wed, 16 Dec 2026 09:41:13 -0800 (PST)
X-Received: by 2002:a05:6000:240a:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4ea5c0472e5mr7379927f8f.28.1797442872636;
        Wed, 16 Dec 2026 09:41:12 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb7a0f44a1sm1494647f8f.16.2026.12.16.09.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:41:11 -0800 (PST)
Date: Wed, 16 Dec 2026 12:41:09 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Peter Hilber <peter.hilber@oss.qualcomm.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	virtio-comment@lists.linux.dev, Cornelia Huck <cohuck@redhat.com>,
	Demi Marie Obenour <demiobenour@gmail.com>,
	Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
	Parav Pandit <parav@nvidia.com>,
	Matti Moell <matti.moell@oss.qualcomm.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Trilok Soni <trilok.soni@oss.qualcomm.com>,
	Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] Add vendor-specific device
Message-ID: <20261216123925-mutt-send-email-mst@kernel.org>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209211224.GB82825@shajnocz.csb>
 <axp6HoPmvBaWgfHc@QCOM-LDTZRie9bq.na.qualcomm.com>
 <20261211213841.GA813336@shajnocz.csb>
 <ayJjOYF0QyWtAF4q@QCOM-LDTZRie9bq.na.qualcomm.com>
 <CAO9ioeXyvMjK76PUx1pUs99AXYANFD9nxKy4oVVM5js6a5ym4g@mail.gmail.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CAO9ioeXyvMjK76PUx1pUs99AXYANFD9nxKy4oVVM5js6a5ym4g@mail.gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: EdKwpVyLaSE5AFA5FGVcVaKGz7M_hminBmVCC401gkg_1797442873
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 05:44:27PM +0200, Dmitry Baryshkov wrote:
> On Wed, 16 Dec 2026 at 17:40, Peter Hilber
> <peter.hilber@oss.qualcomm.com> wrote:
> >
> > On Fri, Dec 11, 2026 at 04:38:41PM -0500, Stefan Hajnoczi wrote:
> > > On Fri, Dec 11, 2026 at 10:06:32PM +0100, Peter Hilber wrote:
> > > > On Wed, Dec 09, 2026 at 04:12:24PM -0500, Stefan Hajnoczi wrote:
> > > > > On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> > > > > I'm not against the approach in this patch, but it's a middle ground
> > > > > between the an in-band identification mechanism and a completely
> > > > > out-of-band approach, so it would be helpful if you could explain why
> > > > > the approach in this patch should be chosen.
> > > > >
> > > >
> > > > The original intent was to keep open the possibility of using a UUID in
> > > > the configuration space for identification. But as written above, I
> > > > think it might be more acceptable to use only existing in-band
> > > > information, the Subsystem Vendor ID.
> > >
> > > I'm glad you're investigating in-band options. That is where I hope this
> > > will land. IMO the advantage of in-band identification is that it
> > > eliminates the risk of problems when multiple vendor-specific devices
> > > have their own probing mechanisms, which may not play well with each
> > > other. It would be nice to have a standardized way of doing that.
> > >
> > > Stefan
> > >
> >
> > I can add requirements on exposing and matching the Subsystem Vendor ID
> > for the MMIO and PCI transports (where the ID exists), assuming that is
> > not considered too prescriptive on the "platform specific" behavior.
> 
> This would mean that here can be only one "custom" device per each
> PCI-ID Vendor. I think that might be too tight.
> 
> If we are going to define a "vendor" / "underspecified" /
> "experimental' / etc. device, please, let's define a useful extension
> mechanism straight from the beginning. The UUIDs sounds like like a
> "least evil" compromise.
> 
> -- 
> With best wishes
> Dmitry


I am not at all interested in helping this kind of device beyond
helping them stay out of our hair.

They make a decision to take their toy and not participate in the
community, it's their toy to break and if they do they keep both
pieces.


-- 
MST
