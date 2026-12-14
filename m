Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251685;
	b=b+hwL4VAZQdhzA6lcSf3CmrqOLip2KTAd25Edg5l7LrL6Z/7v+T+m23yudlp4n5AF83/
	 2ZkhoTVEAkgZDJWGS0cL/QvqVXzymp/2fvRXPDGCoLcGsje7NRklrcVA/KS/79TW6Jr7K
	 2GnDhLFZ11M1EFNjxAB6bHGCZ+8zYsqYbQud7Lp+ExppwB4efYJKxs5k5wo3SdJZdmMyY
	 p7/IIzUHTwOSiWxXV+w17hwJPYGeHsPZwPKQovWsOiU6xd2+FQylyZv8MyzFFfV4QVVur
	 w31ldN1UiTSIMPhBXsZXmoITZFKO1bpT0Y+v4ic5vnZFUXn2LOimMtXsBuLAjfpc2dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251685;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=nh/iUZsHo7v+FKVjE7kazj/z3/KyTYXcxUzIJ8xyrp0=;
	b=ZqMZMxaPzMibXOAeI2rFEoOoVHkuWYFt7jxkQE1jZXXyNW2HvTYmVDMqUAK4f0+dXQ1e
	 f+3zprUg7RR/u9yKNf7UjBhpymS5VbtTE5vlrDNpd947zhbjdSJPKuzKuZVdGJxEZ8MrP
	 FbzxGN1KKwZ+5J4oxWDHybgRwMKHfqMR2hkUzU5lEhIKLJK5bZdak8M8vvnNnFP+j0EjR
	 VwCYtC119pVe5A5R4QTdf3447mHg6M70YVxMn0woFf3HocuEoYSVGCGU/hdMwtEylnSM2
	 gWgsi6hwZh18tGro1i5dZ7Sts3LeNpR5O1JYil2DGncfCj7ZpY/HrtLwueQ8UqQn4vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XP6yLnVj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 731FE606A31D
	for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 12:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 731FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XP6yLnVj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797251684;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nh/iUZsHo7v+FKVjE7kazj/z3/KyTYXcxUzIJ8xyrp0=;
	b=XP6yLnVjBcd8PvyABuElfHxk8oIVy/JC1BF2nlAsHuS66HyRrcnQKvKTSN2cwR5YSi70G6
	8RpKBrSMNff9eCp/e2SmcplDjfdlguXPgdm5Os4GrbOLSccOnSzyGVAjm3t4WX0WiW30+2
	2gt6FAg6Ih6Q2Nmsts8TZKLHQ2wJwG0=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-52-e_jWWWtCOsCj0W7TEx0I-w-1; Mon, 14 Dec 2026 12:34:41 +0000
X-MC-Unique: e_jWWWtCOsCj0W7TEx0I-w-1
X-Mimecast-MFC-AGG-ID: e_jWWWtCOsCj0W7TEx0I-w_1797251680
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc2948c6a1so22910105e9.0
        for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 04:34:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251680; x=1797856480;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nh/iUZsHo7v+FKVjE7kazj/z3/KyTYXcxUzIJ8xyrp0=;
        b=MjfqjoVDCcClSVwQvueYzhXydZM4fV6BaUTGspPXCQmktKZ/0uNgES9KYXZfxluMQv
         XPGifRxAhst5dNhuttiuYQCTYiNXP2ujB1rzOVDKAxBlJjKEueBnFm6WeAYGZDBHU7EU
         k0yohx4EMb9/oE3gM2pkJUVWKP7yu3fwyLaXp3xXawD1thhEV/HXoYHuyoegxgiPfAaF
         R5IXXEaWuR5ZW46RuWqCWQIq0thsI73ig3tV72hPsV86sTWRq60YrluP71wM68lbvRJ7
         zYhEdx6bDQQRMJccMm/OirRaJNDKsbvt7PFDp33Q7ZWRdMexIXch0p2S2PweXjduUiGE
         3meQ==
X-Forwarded-Encrypted: i=1; AL+hErFXfVi9Tn7u1jm4Y1Gtn9vX1PXaj+rBHdQtjKWA+B+0nst9a9KGSB1kv7SRKzR8IW24xBoPk74ATqbF6n2PUg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Apsm2a1HFidfROFhcOHbAQsV5hbb7/eBWLapZT9b57KmNVR+x
	itn2Ul9v9QPj9MYks7yObu4ar5dVP1Pk8LFvj6rMUPz18Xa0PjHVJxzhbm/97bUpTbKJYh8UxNJ
	J0s9B1CbyDpJW6l0r4qJ6bro0VCuDauVxrkYDCL+ve3jT/6t1Kfv1W+oz2GAhi2FUqpkw
X-Gm-Gg: AZFdTZc8Oo1EjObR479MwWW0v7P6Pm0dMIxCWZYUxAqEi0lSmw1UPZZZwotHmb2pmDo
	d2+Izg2sr46EaYdr6ExYSwUZmpYkfmey72sujtdvGVI0MJSgWXZ+lZVaJs6jIzWlOVucQoIU0As
	aVe/9hQ9yjiZxePTnhgMhT6bLZ66Y62vehSfaHJutKLuVRLADd2/XMgTZBsC3fTd9t6f3139HYc
	Cowq7zb2dGlj1a1m0HsSOnVOzsiLvSHFF8Qxhpyss4V/Lji4+BgeFIKeK5dQj13v1aMjAI973WL
	WZJBwXdmwaFqGpjAYi+F5XMqQIwhRDhLttuaVMW3jRdaM46DY9E2FXUH3/56/LbM+rrPHDKrc7C
	jIKnNY7Fa54VBqvayD3gK40BryijPQKqsgEn2UUFMJA==
X-Received: by 2002:a05:600c:8b45:b0:4bd:85b1:4e9b with SMTP id 5b1f17b1804b1-4bd85b150aamr30015665e9.21.1797251680039;
        Mon, 14 Dec 2026 04:34:40 -0800 (PST)
X-Received: by 2002:a05:600c:8b45:b0:4bd:85b1:4e9b with SMTP id 5b1f17b1804b1-4bd85b150aamr30015265e9.21.1797251679464;
        Mon, 14 Dec 2026 04:34:39 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774a88sm277324675e9.5.2026.12.14.04.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:34:38 -0800 (PST)
Date: Mon, 14 Dec 2026 07:34:36 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Val Packett <val@invisiblethingslab.com>
Cc: Jasper Wise <jaspwise@amazon.co.uk>, virtio-comment@lists.linux.dev,
	Alexander Graf <graf@amazon.com>, Jason Wang <jasowangio@gmail.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Parav Pandit <parav@nvidia.com>, nh-open-source@amazon.com
Subject: Re: [PATCH v6] Add VIRTIO_F_DMB (Device Memory Buffer)
Message-ID: <20261214073036-mutt-send-email-mst@kernel.org>
References: <20261109143451.60558-1-jaspwise@amazon.co.uk>
 <52fe27d3-e926-4282-b145-e0dae8b42310@invisiblethingslab.com>
 <20261214063253-mutt-send-email-mst@kernel.org>
 <b656fb5f-cbe7-4c17-ba0c-37667dc085dd@invisiblethingslab.com>
 <20261214065305-mutt-send-email-mst@kernel.org>
 <24795351-4d20-4ad2-a08d-72ed50dd9657@invisiblethingslab.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <24795351-4d20-4ad2-a08d-72ed50dd9657@invisiblethingslab.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Fq4LSVB5u-AheFcwKN9YKlYRExiCzABfkHw5uRD5SKg_1797251680
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 09:10:17AM -0300, Val Packett wrote:
> 
> On 12/14/26 8:53 AM, Michael S. Tsirkin wrote:
> > On Mon, Dec 14, 2026 at 08:51:58AM -0300, Val Packett wrote:
> > > On 12/14/26 8:33 AM, Michael S. Tsirkin wrote:
> > > > On Mon, Dec 14, 2026 at 08:29:35AM -0300, Val Packett wrote:
> > > > > Hi,
> > > > > 
> > > > > On 11/9/26 11:34 AM, Jasper Wise wrote:
> > > > > > From: Alexander Graf <graf@amazon.com>
> > > > > > 
> > > > > > Virtio devices assume R/W access of guest RAM to perform DMA into it to
> > > > > > access its virt queues and data to operate on. This basic assumption
> > > > > > leads to multiple problems:
> > > > > > 
> > > > > > Confidential Compute - In SEV-SNP or TDX, the host has no direct access
> > > > > >                           to all of guest RAM. We work around DMA access by
> > > > > >                           having the guest limit DMA access to a common
> > > > > >                           shared memory window between guest and host
> > > > > >                           (swiotlb).
> > > > > > 
> > > > > > Vhost-user - vhost-user backends require access to all guest memory, not
> > > > > >                 only the memory they are actually supposed to access. This
> > > > > >                 is fine for trusted backends, but if you want to limit
> > > > > >                 visibility into guest, you need to do weird stunts like
> > > > > >                 bouncing memory in the vmm [1].
> > > > >   From the Qubes OS side, we've been working on virtio-gpu on Xen (with a
> > > > > vhost-user backend + a frontend implementing virtio-mmio on Xen PVH), and it
> > > > > turns out we also have a need for a fixed region… but *not* for restriction,
> > > > > rather a pool/arena region for performance.
> > > > > 
> > > > > Our use of Xen grants already restricts host visibility into guest RAM to
> > > > > only the regions the guest specifically wants to share —dynamically— and the
> > > > > Linux kernel already has DMA hooks for virtio devices that grant the memory
> > > > > used for virtqueues, payloads and so on to the backend ("host") domain.
> > > > > 
> > > > > However, we ended up hitting a performance wall using that model as-is: the
> > > > > gpu backend was constantly mapping-unmapping the payloads (command buffers
> > > > > and such) through very slow hypercalls. And to fix that, I've implemented a
> > > > > custom pre-allocated arena region, which is… weaker but vaguely *related* to
> > > > > this proposal overall I think?
> > > > > 
> > > > > (In our case the pool is owned by the guest driver, which writes pool
> > > > > base/len to MMIO config region on probe. The backend uses that to eagerly
> > > > > map that ahead-of-time and share with the frontend, which reuses the mapping
> > > > > whenever a payload address falls into the mapped region.)
> > > > > 
> > > > > > To restrict DMA visibility, virtio-iommu allows the guest to open specific
> > > > > > windows into guest memory to the device, but it comes with its own bag
> > > > > > of problems, such as dynamic allocations and complicated device <->
> > > > > > iommu connections that need to be represented reliably.
> > > > > > 
> > > > > > Instead, introduce a simple mechanism that lets a device communicate
> > > > > > through its own dedicated shared memory region: Device Memory Buffer.
> > > > > > A device that offers Device Memory Buffer exposes a shared memory
> > > > > > region, owned by the device, in which the driver places the virtqueues
> > > > > > and the buffers they reference.
> > > > > > 
> > > > > > Once VIRTIO_F_DMB is negotiated, an imaginary per-device IOMMU
> > > > > > translates bus address N to position N in the region, for every N from
> > > > > > 16 up to the region's length, and translates no other address. That
> > > > > > covers the virtqueues, the buffers, and memory a request refers to, such
> > > > > > as the backing pages a GPU driver attaches to a resource. To process
> > > > > > virtqueues the device reads and writes no guest memory outside the
> > > > > > region. Addresses that are protocol messages about guest memory, such as
> > > > > > balloon page frame numbers, keep the meaning their device type gives
> > > > > > them.
> > > > > ..but we don't want it to affect the backing pages of guest blobs
> > > > > (virtio_gpu_mem_entry), those deliberately come from arbitrary guest
> > > > > userspace applications (I have in fact proposed spec changes to upstream
> > > > > what we're doing there[1]).
> > > > > 
> > > > > We only want a fixed memory pool to avoid dynamic share-unshare map-unmap
> > > > > churn right now. It would be nice if we could somehow fit our use case into
> > > > > this proposal if it gets accepted and implemented, to not have more than one
> > > > > fixed-pool-shaped thing in the API surface! but this difference is making
> > > > > that seem a bit difficult.
> > > > > 
> > > > > If you have any ideas on how that might fit into your design, please tell
> > > > > me!
> > > > > 
> > > > > 
> > > > > [1]: https://lore.kernel.org/virtio-comment/20261124211931.809982-1-val@invisiblethingslab.com/
> > > > So what is wrong with just mapping this pool in a viommu?
> > > Xen grant-dma-ops is already our "iommu"; mapping the pool is not an issue.
> > > 
> > > I'm talking more about the entire concept of having a fixed pool/region
> > > that's negotiated between both sides, and having the kernel allocate
> > > virtqueue payloads from it.
> > > 
> > > So far, Linux has been using straight kvmalloc/kmem_cache_zalloc/etc. for
> > > all of it — I have custom local patches that do gen_alloc from the pool, and
> > > custom MMIO config regs to negotiate the pool.
> > > 
> > > DMB sounds similar because it also negotiates a fixed region (but provided
> > > by the device as SHM, not by the guest), and so it would also involve having
> > > the guest suballocate from said region?..
> > > 
> > > The mail above says "virtio-iommu allows the guest to open specific windows
> > > into guest memory to the device, but it comes with its own bag of problems,
> > > such as dynamic allocations". Well, we also have specific windows into guest
> > > memory working just fine, and the dynamic allocations turned out to be a
> > > problem indeed — a performance one..
> > So ... don't do dynamic allocations? What is forcing you to do them?
> 
> I've just said that Linux has been dynamically allocating from anywhere
> since forever, and I have patches to make it not do that, but that
> inherently involves negotiating a fixed region with the device backend.

This is what I do not get. What does the device care? Give it an
address, it will access. Where does the need for negotiation come from?

> No
> one is forcing anything, I'm literally replying to a proposal that involves
> standardizing such a fixed region because I would like to reduce
> non-standard modifications and standardize/upstream what's possible.
> 
> You have not offered any ideas on how that could somehow be done without
> modifying the spec, only short dismissive "just do X" replies without
> understanding the issue.
> 
> 
> ~val

Sorry if this sounds dismissive but yes, I absolutely don't understand
the issue.  I can just let it be, or you can try explaining and maybe I
will see a way to extend this to cover your usecase, or suggest a
simpler way for you.  That's up to you.
Or maybe Alex understands and will answer.

-- 
MST
