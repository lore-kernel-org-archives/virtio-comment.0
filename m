Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248013;
	b=n8IO/qApbeBXcF7xBB9NpK0tklbBHCIZxP3dW/MkruLhepOXIRayhCHP+YoMe8fgU3kF
	 kzidZlRgJgmBAklCO2jVgZ59PizJGF75OnZ93Mt0DVqBnLMzZT6CXQ0T4KXOWcX3YERKR
	 OViY0iYqainvDAKPv/Fku3HXgkdOny4vOeOujzWDZbJkrarZjN4xP2+Hh95nWjD7JX/rU
	 uUzYq8h1VW0ltIatsVpJbNNLxo7UPoqTg6rvMUnFikVn7FeQj/NVjjBkCTMOKOS447nZ1
	 oDgO2kZ59Ay9ZdssOCwcx8+hVmN491YJRVJU9bsmH1DHUqkgpr7kxWGM1AmPCFr9e4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248013;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=houBe3ESKUskIUbTlxrJcVTJ7KkLcbZJ78FXrAKLQb4=;
	b=rdOBfbj8snv9CwxCgb3f32hD6Dt7nRc991ECrXZUkYAA0LyYcDFe6cKO+inajfFPreEo
	 Nhfz9HTnuvAiWWYXyTpKSOILuEg0/ETGLSEqEEoCqv1PMcIWI73DcTp4z4qUH8WJuJXnz
	 FaF0Ktxf/u1NZjjbxS47H/rSmfZNkJSw/VfY0UhnLEC0QZwhu6s0FokoTKHedZXPMLQoc
	 VEs1wkqgkv3FJ5atDT6HXoxbsVfifPX1AHV5sK/RrG1PWAvEJk9G3HPmdHMhZRp6uQA1O
	 U7lOs9KPps/KNJ9mh1BxtDAMmXWRefJ6rwFmmw5XEBTLVs7lY+5tO6yz62aHfa6mQhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ERW9zLnF;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C559E606A697
	for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 11:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C559E606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ERW9zLnF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797248012;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=houBe3ESKUskIUbTlxrJcVTJ7KkLcbZJ78FXrAKLQb4=;
	b=ERW9zLnFMGESHQv/NcfYb1mBV4LG/CVU7ravTCnCH+LtlEvd67VPAJuOXC/7O0C+e2TnpQ
	ExrU7m+vixIHtev4TIu5OMVYgtjJMZJ6c/ntOiNifkS5ShnJaf8f5SSfKuyako3LQlb1DS
	WhnXxnvyHRsoX560tFZXoaEHwcTKffk=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-340-Df2-7xPPN5CaPTUVSmsXGA-1; Mon, 14 Dec 2026 11:33:29 +0000
X-MC-Unique: Df2-7xPPN5CaPTUVSmsXGA-1
X-Mimecast-MFC-AGG-ID: Df2-7xPPN5CaPTUVSmsXGA_1797248009
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48c6a1d4034so2425517f8f.0
        for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 03:33:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248008; x=1797852808;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=houBe3ESKUskIUbTlxrJcVTJ7KkLcbZJ78FXrAKLQb4=;
        b=axGOj7/0H5ghgYpejGjVoVOhMwXHq3bcnJ7tVeCSnxEguXJ5QHIQ7bLeX99DfgATOf
         f9ZkUmyGB9ThJ1imEuKfIl06bs/TWOct0rKcvW31Xc3qSJSkQIH4TqiJ+JJqIrSx3757
         DxkbEoQ4PHBpojiis+anKmO5R/moEa0Sq8ALJCQY+qsqgK5VtloAy/neJFdWe2weF3mk
         TrZJqU7goXOV29Xb2UlcgoTfOgNXiQDOSLygHEBSO6cd4BAJu5/2uGZKlUGAsnKj6fjX
         3IF/omMeE2MDGVwDGLnXOIBhScexbtl8b9J2eIhalZRvoN3JK6mDb4gQ51+/rjICWYcf
         9nGw==
X-Forwarded-Encrypted: i=1; AL+hErFXogtkP0wHCSQVorqvbgDH/uelpoKlDg3h+0Jo/SiSJBRjNyNwel123XFA3Bk2XlY97Dtjy2y+RyXnNPGWzQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFLrbpc/eS817xOXkRlpmbtdf6kaxRlafcQe6EeX8wQyX2W3SRg
	A5Hm6khRXEWivixjgwP791qvXkaTT/WMyXabj6yyobDGqSj5eadJqcu77pPLo9LeF7gpThBAI79
	lzI0hgirRMA5ML0SgZ6nJwOgcZQBL+lDNgPAA5vyKW0UzdutoxYcVCW6LlaADlU2ceu4LcqaYs0
	Dh
X-Gm-Gg: AZFdTZffiMglRo8hDNS6suiiJ0uUqAkorJZIv1Yzb4cLNAlGviLDw/yAjSrcnNbJSQ6
	CNpOdZ3JWDbxQm9bOe+yKj19uAxLKoUG7U08t4GFwA1R2lD2jpOglYh8em9n/2KMyKJrn5uRA9w
	h24j/tswdLH0vFLgs0Sfa0ulqEfCu00DSVAInwL9XV6X4ROxh8GzMJm4rKz8ZW8KY7p3qW4Xnkt
	qESNw0yMLvdpJVrIAX3S9dywr0KGuKq0I52umERG9NBlIDW0rwm0GWGe/Fyt/EZd6FQJQ0kabXQ
	UIWFwClM/jyQSOjW38gLe5Ja4L+OLi6omDRqgfotAId421ajtfmfQ/kJZ1QUfgX8A3+zXjU2rOk
	/N48OUXK2Bwuw9iE5O02kFKJ6DLhmCvR2M0heJLenyw==
X-Received: by 2002:a05:6000:2283:b0:4dd:8439:cfad with SMTP id ffacd0b85a97d-4e55a308eacmr8731162f8f.47.1797248003928;
        Mon, 14 Dec 2026 03:33:23 -0800 (PST)
X-Received: by 2002:a05:6000:2283:b0:4dd:8439:cfad with SMTP id ffacd0b85a97d-4e55a308eacmr8730796f8f.47.1797247999119;
        Mon, 14 Dec 2026 03:33:19 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm11006850f8f.14.2026.12.14.03.33.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:33:18 -0800 (PST)
Date: Mon, 14 Dec 2026 06:33:15 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Val Packett <val@invisiblethingslab.com>
Cc: Jasper Wise <jaspwise@amazon.co.uk>, virtio-comment@lists.linux.dev,
	Alexander Graf <graf@amazon.com>, Jason Wang <jasowangio@gmail.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Parav Pandit <parav@nvidia.com>, nh-open-source@amazon.com
Subject: Re: [PATCH v6] Add VIRTIO_F_DMB (Device Memory Buffer)
Message-ID: <20261214063253-mutt-send-email-mst@kernel.org>
References: <20261109143451.60558-1-jaspwise@amazon.co.uk>
 <52fe27d3-e926-4282-b145-e0dae8b42310@invisiblethingslab.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <52fe27d3-e926-4282-b145-e0dae8b42310@invisiblethingslab.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 0yqoYE9EpnkqEHcV-dGMoeSgzm5yso2SBM9lT7a5KF8_1797248009
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 08:29:35AM -0300, Val Packett wrote:
> Hi,
> 
> On 11/9/26 11:34 AM, Jasper Wise wrote:
> > From: Alexander Graf <graf@amazon.com>
> > 
> > Virtio devices assume R/W access of guest RAM to perform DMA into it to
> > access its virt queues and data to operate on. This basic assumption
> > leads to multiple problems:
> > 
> > Confidential Compute - In SEV-SNP or TDX, the host has no direct access
> >                         to all of guest RAM. We work around DMA access by
> >                         having the guest limit DMA access to a common
> >                         shared memory window between guest and host
> >                         (swiotlb).
> > 
> > Vhost-user - vhost-user backends require access to all guest memory, not
> >               only the memory they are actually supposed to access. This
> >               is fine for trusted backends, but if you want to limit
> >               visibility into guest, you need to do weird stunts like
> >               bouncing memory in the vmm [1].
> 
> From the Qubes OS side, we've been working on virtio-gpu on Xen (with a
> vhost-user backend + a frontend implementing virtio-mmio on Xen PVH), and it
> turns out we also have a need for a fixed region… but *not* for restriction,
> rather a pool/arena region for performance.
> 
> Our use of Xen grants already restricts host visibility into guest RAM to
> only the regions the guest specifically wants to share —dynamically— and the
> Linux kernel already has DMA hooks for virtio devices that grant the memory
> used for virtqueues, payloads and so on to the backend ("host") domain.
> 
> However, we ended up hitting a performance wall using that model as-is: the
> gpu backend was constantly mapping-unmapping the payloads (command buffers
> and such) through very slow hypercalls. And to fix that, I've implemented a
> custom pre-allocated arena region, which is… weaker but vaguely *related* to
> this proposal overall I think?
> 
> (In our case the pool is owned by the guest driver, which writes pool
> base/len to MMIO config region on probe. The backend uses that to eagerly
> map that ahead-of-time and share with the frontend, which reuses the mapping
> whenever a payload address falls into the mapped region.)
> 
> > To restrict DMA visibility, virtio-iommu allows the guest to open specific
> > windows into guest memory to the device, but it comes with its own bag
> > of problems, such as dynamic allocations and complicated device <->
> > iommu connections that need to be represented reliably.
> > 
> > Instead, introduce a simple mechanism that lets a device communicate
> > through its own dedicated shared memory region: Device Memory Buffer.
> > A device that offers Device Memory Buffer exposes a shared memory
> > region, owned by the device, in which the driver places the virtqueues
> > and the buffers they reference.
> > 
> > Once VIRTIO_F_DMB is negotiated, an imaginary per-device IOMMU
> > translates bus address N to position N in the region, for every N from
> > 16 up to the region's length, and translates no other address. That
> > covers the virtqueues, the buffers, and memory a request refers to, such
> > as the backing pages a GPU driver attaches to a resource. To process
> > virtqueues the device reads and writes no guest memory outside the
> > region. Addresses that are protocol messages about guest memory, such as
> > balloon page frame numbers, keep the meaning their device type gives
> > them.
> 
> ..but we don't want it to affect the backing pages of guest blobs
> (virtio_gpu_mem_entry), those deliberately come from arbitrary guest
> userspace applications (I have in fact proposed spec changes to upstream
> what we're doing there[1]).
> 
> We only want a fixed memory pool to avoid dynamic share-unshare map-unmap
> churn right now. It would be nice if we could somehow fit our use case into
> this proposal if it gets accepted and implemented, to not have more than one
> fixed-pool-shaped thing in the API surface! but this difference is making
> that seem a bit difficult.
> 
> If you have any ideas on how that might fit into your design, please tell
> me!
> 
> 
> [1]: https://lore.kernel.org/virtio-comment/20261124211931.809982-1-val@invisiblethingslab.com/

So what is wrong with just mapping this pool in a viommu?


> > Without VIRTIO_F_DMB, a driver passes physical addresses, or addresses
> > that the platform IOMMU translates if it negotiated
> > VIRTIO_F_ACCESS_PLATFORM. VIRTIO_F_DMB is an exception to both for the
> > addresses it reinterprets.
> > [..]
> 
> 
> Thanks,
> ~val
