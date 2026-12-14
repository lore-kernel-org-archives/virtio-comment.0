Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249229;
	b=xOA3rbFRJHjH+8mCQ42QAa62LecPCrGnrD+I2CYoKgcLNeTRKHmDWV+5jsHy7GWd13pG
	 D1dYBnPfr7XR8+rBPL3wAqhNzD8HyII6IT2rgTd7jmrFLKuoD1/4basw3WCYEg2XJaAB7
	 Pz1de7TUeVbe+CfeX8ACSfj239ihOHhjprY2IVgyKUdnylr9eQt8NEpg6uaJHhoDgzJti
	 iE2SifSadE3XgeCubxkmd4DPlDN22gAtCFd1djU4BEY0Izo8yDvV5CSC9UniN7sUHfAlN
	 A1EX6gZ8CyjIZJfsc6+84c8Ws0KuDLo4CbPDJA4jw4eKbq7Y16DDNQ5xEtkdBdduizw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249229;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=d4nNFsncgO7zLJkcM8hRi22GxKnYg89a1EkTfOSjY+E=;
	b=i84xmkdxZbaVNVPyYyl1d6w5o0JlKnophGHmRXncVOKS6P1oGlgAfTvfPdebSfGNFIVX
	 irYolpB3LBk4b4nY6w7Tqiixvo/eB6CR40Q6dlj2h8DwJpt8QKsG8+OYZRY/+AGiXdjDi
	 7R8Bm9HsyjvtVxiECTc4zIxFUaKGCG89zuONIonJ9Jp9kNpesQYiyw8QwFzWankCtCbpD
	 RuBQzVhJebqWKfyVq8es1ygkS/wIsu8gKIZO4gljK1Cz9jX4QrhDb/a8aTKa1uJdrLFm5
	 3IFE9GAuwTFEOZsfdhMKWb3JTN7msvKbvZeLzWclXkF5SE/o0Mj9aM3rvIFjCxoR+Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ScEnHLvY;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9812606A31D
	for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 11:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9812606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ScEnHLvY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797249228;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d4nNFsncgO7zLJkcM8hRi22GxKnYg89a1EkTfOSjY+E=;
	b=ScEnHLvYvZy+9AxxL8XoZowpX05LShs1W2K6TBGBCCRbDDxPuPWcEY9UH5aquXTEqUPd0g
	vbRBjSScjpjwuQAkkS0X+w8ZYMnn+4fGJ8wE3bz8Xpa6PvexP5S9ARvLaxo4ljGyakrwj+
	GQpw9mOdqqcxFGhaTulhvMioBJXbAu8=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-214--jfWit_1Nxayiz6dxI8g8Q-1; Mon, 14 Dec 2026 11:53:45 +0000
X-MC-Unique: -jfWit_1Nxayiz6dxI8g8Q-1
X-Mimecast-MFC-AGG-ID: -jfWit_1Nxayiz6dxI8g8Q_1797249224
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bba5f21b85so18020675e9.1
        for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 03:53:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249224; x=1797854024;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d4nNFsncgO7zLJkcM8hRi22GxKnYg89a1EkTfOSjY+E=;
        b=YNmPm1q2joMaOh01QpEh4m3Y9Gh9Y+kZbxBfQNgZl2euxtcvIRTVV/0QKV2uQFWEra
         dC3MVdN27/4n8N9YpOrPygQpVDQwhboU/xHe9c8NbU001zXpw7qDjAdwkTPPRxkkybps
         PbX2GFal750mzOB3EsKSOsYXVgfVsXyVzRZkAdlYyrwsD92GIoacU448dB2Aq/wAyAmH
         tFB2/OD79NV/d1UqMwr84JJaS0qBTow7TVdygtIUNH0gfEwOwV4TPuy4x+GfJtmgXd5m
         FlI0EVEF4OeSWzQEUO4K4PUIGIwE01CQGzUluaqHoXqRMnHTiWJFGNtqLZMDnDm08wRk
         2oDA==
X-Forwarded-Encrypted: i=1; AL+hErFwOWlU+2SfH2/PDpTnn1eEOS2XPKr/QHGBv1WwajsHp13Bkpt5YLSYBtOVW8LQOQ9CYIifNfT6Z7S/+4ZOuw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9QpSJ8s/vozL2Prhq/rnJMmuN0IMFPFB4hXD6DVkFPL+G2MGK9
	mGt46cQzc1Jjd6bpP5vy0crxC1pEdARUF7PrXXtGOk3UEV3WI3nHfXmCEJcDoKgHPy3ES3FMI4O
	KmzBMznpDEu5FTPdWYO24oo1gf8VvOT6CjYKpVz8ZMsC9K3pwkpr8TaHQAXZSj2gY4Jg6
X-Gm-Gg: AZFdTZfIPVfk/Vpgv2pwnqcvIb5FHRWIj+LkLcE5640zj5lpOHK5t1pDfT4Nx6Nmwpp
	48135Wvd6VdeKyivL+bYT2CNNtan2DNPPFxVDhy426LKmQLvuRojmrnoeebhQbB3TcipKzsSyrZ
	loYr55XrmA5lONUJqkXHmTIw8GXfC3p3AODEXYU/zWliyZhZzm4mgIGIK0YHB0Cl/D3GCPXk3LB
	9swSo8zsRXfCuqaGTE+Fzm+cWFXXDNVqRF1wJ8D1nqXCExgVLic2jsgXOsZIzviTirRejyaSDdM
	WMMhmvXdjD1LKvrt0L4Xlofh3351BSLqLX99atzbCkS3PBrKPy2WCtHupBSTnk66CeVreq8D556
	1oLNhzljoDfOXCZsDqveMqLPC932cw9Q+j8kxfjZgMQ==
X-Received: by 2002:a05:600c:3d08:b0:4bc:2614:89bb with SMTP id 5b1f17b1804b1-4bc31c48bdcmr136700905e9.17.1797249224265;
        Mon, 14 Dec 2026 03:53:44 -0800 (PST)
X-Received: by 2002:a05:600c:3d08:b0:4bc:2614:89bb with SMTP id 5b1f17b1804b1-4bc31c48bdcmr136700345e9.17.1797249223760;
        Mon, 14 Dec 2026 03:53:43 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd5d98f8c9sm117358395e9.12.2026.12.14.03.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:53:43 -0800 (PST)
Date: Mon, 14 Dec 2026 06:53:40 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Val Packett <val@invisiblethingslab.com>
Cc: Jasper Wise <jaspwise@amazon.co.uk>, virtio-comment@lists.linux.dev,
	Alexander Graf <graf@amazon.com>, Jason Wang <jasowangio@gmail.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Parav Pandit <parav@nvidia.com>, nh-open-source@amazon.com
Subject: Re: [PATCH v6] Add VIRTIO_F_DMB (Device Memory Buffer)
Message-ID: <20261214065305-mutt-send-email-mst@kernel.org>
References: <20261109143451.60558-1-jaspwise@amazon.co.uk>
 <52fe27d3-e926-4282-b145-e0dae8b42310@invisiblethingslab.com>
 <20261214063253-mutt-send-email-mst@kernel.org>
 <b656fb5f-cbe7-4c17-ba0c-37667dc085dd@invisiblethingslab.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <b656fb5f-cbe7-4c17-ba0c-37667dc085dd@invisiblethingslab.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: u8nmFb1XJqKqwUbx2cvG5JAJHxyxcLdPf4qwZnKQII4_1797249224
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 08:51:58AM -0300, Val Packett wrote:
> 
> On 12/14/26 8:33 AM, Michael S. Tsirkin wrote:
> > On Mon, Dec 14, 2026 at 08:29:35AM -0300, Val Packett wrote:
> > > Hi,
> > > 
> > > On 11/9/26 11:34 AM, Jasper Wise wrote:
> > > > From: Alexander Graf <graf@amazon.com>
> > > > 
> > > > Virtio devices assume R/W access of guest RAM to perform DMA into it to
> > > > access its virt queues and data to operate on. This basic assumption
> > > > leads to multiple problems:
> > > > 
> > > > Confidential Compute - In SEV-SNP or TDX, the host has no direct access
> > > >                          to all of guest RAM. We work around DMA access by
> > > >                          having the guest limit DMA access to a common
> > > >                          shared memory window between guest and host
> > > >                          (swiotlb).
> > > > 
> > > > Vhost-user - vhost-user backends require access to all guest memory, not
> > > >                only the memory they are actually supposed to access. This
> > > >                is fine for trusted backends, but if you want to limit
> > > >                visibility into guest, you need to do weird stunts like
> > > >                bouncing memory in the vmm [1].
> > >  From the Qubes OS side, we've been working on virtio-gpu on Xen (with a
> > > vhost-user backend + a frontend implementing virtio-mmio on Xen PVH), and it
> > > turns out we also have a need for a fixed region… but *not* for restriction,
> > > rather a pool/arena region for performance.
> > > 
> > > Our use of Xen grants already restricts host visibility into guest RAM to
> > > only the regions the guest specifically wants to share —dynamically— and the
> > > Linux kernel already has DMA hooks for virtio devices that grant the memory
> > > used for virtqueues, payloads and so on to the backend ("host") domain.
> > > 
> > > However, we ended up hitting a performance wall using that model as-is: the
> > > gpu backend was constantly mapping-unmapping the payloads (command buffers
> > > and such) through very slow hypercalls. And to fix that, I've implemented a
> > > custom pre-allocated arena region, which is… weaker but vaguely *related* to
> > > this proposal overall I think?
> > > 
> > > (In our case the pool is owned by the guest driver, which writes pool
> > > base/len to MMIO config region on probe. The backend uses that to eagerly
> > > map that ahead-of-time and share with the frontend, which reuses the mapping
> > > whenever a payload address falls into the mapped region.)
> > > 
> > > > To restrict DMA visibility, virtio-iommu allows the guest to open specific
> > > > windows into guest memory to the device, but it comes with its own bag
> > > > of problems, such as dynamic allocations and complicated device <->
> > > > iommu connections that need to be represented reliably.
> > > > 
> > > > Instead, introduce a simple mechanism that lets a device communicate
> > > > through its own dedicated shared memory region: Device Memory Buffer.
> > > > A device that offers Device Memory Buffer exposes a shared memory
> > > > region, owned by the device, in which the driver places the virtqueues
> > > > and the buffers they reference.
> > > > 
> > > > Once VIRTIO_F_DMB is negotiated, an imaginary per-device IOMMU
> > > > translates bus address N to position N in the region, for every N from
> > > > 16 up to the region's length, and translates no other address. That
> > > > covers the virtqueues, the buffers, and memory a request refers to, such
> > > > as the backing pages a GPU driver attaches to a resource. To process
> > > > virtqueues the device reads and writes no guest memory outside the
> > > > region. Addresses that are protocol messages about guest memory, such as
> > > > balloon page frame numbers, keep the meaning their device type gives
> > > > them.
> > > ..but we don't want it to affect the backing pages of guest blobs
> > > (virtio_gpu_mem_entry), those deliberately come from arbitrary guest
> > > userspace applications (I have in fact proposed spec changes to upstream
> > > what we're doing there[1]).
> > > 
> > > We only want a fixed memory pool to avoid dynamic share-unshare map-unmap
> > > churn right now. It would be nice if we could somehow fit our use case into
> > > this proposal if it gets accepted and implemented, to not have more than one
> > > fixed-pool-shaped thing in the API surface! but this difference is making
> > > that seem a bit difficult.
> > > 
> > > If you have any ideas on how that might fit into your design, please tell
> > > me!
> > > 
> > > 
> > > [1]: https://lore.kernel.org/virtio-comment/20261124211931.809982-1-val@invisiblethingslab.com/
> > So what is wrong with just mapping this pool in a viommu?
> 
> Xen grant-dma-ops is already our "iommu"; mapping the pool is not an issue.
> 
> I'm talking more about the entire concept of having a fixed pool/region
> that's negotiated between both sides, and having the kernel allocate
> virtqueue payloads from it.
> 
> So far, Linux has been using straight kvmalloc/kmem_cache_zalloc/etc. for
> all of it — I have custom local patches that do gen_alloc from the pool, and
> custom MMIO config regs to negotiate the pool.
> 
> DMB sounds similar because it also negotiates a fixed region (but provided
> by the device as SHM, not by the guest), and so it would also involve having
> the guest suballocate from said region?..
> 
> The mail above says "virtio-iommu allows the guest to open specific windows
> into guest memory to the device, but it comes with its own bag of problems,
> such as dynamic allocations". Well, we also have specific windows into guest
> memory working just fine, and the dynamic allocations turned out to be a
> problem indeed — a performance one..

So ... don't do dynamic allocations? What is forcing you to do them?

> 
> Thanks,
> ~val
