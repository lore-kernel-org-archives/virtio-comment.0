Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247783;
	b=134Hmq1Z1kIhTth/4jIM/yCRlbmQ1tj4eFdhuLcnNC5iaiMdLH+TmHY86sYZtcEjsBRd
	 MC47Ql/jpnK/2tmEdwqQG7L4dB/zNLkEGFYnglJ+GsOEWaJQxvf/jhcPG/sXwt5hNVtFF
	 xmhmwYb4/kpH0IoxpFDIgsJVbpz/C8OYxCY5OxvOa5hly4MyYCKDlgS6G2SVSCWFt5b5g
	 XBdvBz+GhKf9EY03xW6nHeTNekeYtYFwsnpgFpvNCvav2h4KAi0XSzEdZ4SbYTSn8C4vv
	 YpMJbInXtQUT7zUAr0/PK6UnuNxOoymqptFjUFkQdoZisZxnvGRVjzsyyH8iDprYFbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247783;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BuPScB+AochmOq/feWL9NIHvMTRnr/pdaJ6XJ3SPOHI=;
	b=rlcQUX0hQO1xDK52CWsPDcIzx7adC8EXs9A1uMHmy+Wb/2oHizoPw/dWBQ7SBYiq9nom
	 xTtcv3Z/5j3TXjtKcy2AYIBdmD9LqXkIa7tsE3WWL9kLY6h7NVxHVq6gRB4DKqCOiCo9Y
	 nCW/lLnHjDuiyBnQym7RL7rhHR/IH5HzPNhX7NNl31pE/NkM0w2n1OREuPLkzUyVSF0fY
	 X+Ny/Ydp7Rh5smZblB79kpnIouUjvmLNaLwIaafFVg1zF2uTeOWh1OWtHd9W9oXoNX8qu
	 JO91cZzI2y/ByCblo41rPnNyd5HLDpRSpNDPeyDMOg1++cphpBaq75QhYZNeuZ5gN7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=invisiblethingslab.com;
	spf=pass smtp.mailfrom=invisiblethingslab.com;
	dkim=pass header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=SLObLF1G;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="KUuc/Rrw";
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59666606A32C
	for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 11:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59666606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=SLObLF1G;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KUuc/Rrw
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id A42BA1D007F7
	for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 06:29:41 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 14 Dec 2026 06:29:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	invisiblethingslab.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797247781; x=1797334181; bh=BuPScB+Aoc
	hmOq/feWL9NIHvMTRnr/pdaJ6XJ3SPOHI=; b=SLObLF1G9O6olsu8RGohT/PHVx
	8cdyZJCAiQ9rJJ7kg+R/e8tVMr9Zng7/pIrT2y8KnIvMHt2/ue6kzy0wBhElVJyf
	T5ccAc9+Y/w6GKZwj52wo0Mh83V+HBDdyX1J1RufsA29DUi5QzI5dsxUqVTGnO08
	lgLJOVeukDFcRCw+7GyUsL41Wl8PeJS4pCobKoFc0ugPI6ijr1H51iXxoXwqy9ul
	NNCXGU6nIwIz/jHb8jQzVnHR+1xUGJHQ0B69/ythoau42taLX4/v8F76wYQOS1yj
	ZE+Cd4zpPheRl50zTn2c5P3oAkFmD0c6v/kUccxYWQFZukIVBTAizahiUAhg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797247781; x=
	1797334181; bh=BuPScB+AochmOq/feWL9NIHvMTRnr/pdaJ6XJ3SPOHI=; b=K
	Uuc/Rrw5FNXy79Rpu0uX0EoId4Wms+7UMXpE6pfNUGFbhvudBJFUPfswXiQ7PzKD
	BwdNU5xvNNx+RRKY0QGXhRtXcMwdlLH0vnaSxNjOz/Tq7pGocEIPA4JJudV2255P
	jZhzqJDez8WHWJWGmY66WQCtN/c5HH322CMCq/NY9NzDAnyUJfIl2hcTMBqKRPlA
	byHNT7eu6d9gEwD5b441QbRZTDb0VzpG9B82676YqFmhEAU8EPnkjjuj8AokSp2b
	Z/rhHOnmpCvKhO8Iu9FpEqgJyzj72vEJ8axjCsP1NRGwpfS2qObQhEownaVfeK92
	iMhkgPg19TLEFQH8V6srg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=invisiblethingslab.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797247781; d=invisiblethingslab.com;
	mf=PHZhbEBpbnZpc2libGV0aGluZ3NsYWIuY29tPg==;
	rt=PHZpcnRpby1jb21tZW50QGxpc3RzLmxpbnV4LmRldj4=;
	s=fm1:rsa-sha256:iXW3qaIalLSZzb6lneB64MpCQ25gg9hX2bY6XJxxHitwJCL
	sNzRwoeSWA7UDkjEPJdHGhVuQS/M4YRc/IF7sIIdtP/gCxwAkDDa3/TmoicOkKBN
	IFp/MiVoXKoMHj9LYEhf0xBOmtWh3uUUa6bSi9UpJwSfTplcqMipt+6n4Nb4l3GX
	FYsUAlbLhgSu1Q6bQal9/9XKfCZEwx4Iq9s/yICNZ8hYwX9KsHle46LYKxGwBCMX
	9Zx0HVNthb1zqBoP+GU2v6EKi63jUkDDRox3r49vi7e/XWwZNYGohQ7YQKMWWO47
	BU4F23PnQ8LcDP3/TlU7ZKW3FL9ma5BIyKFrlCA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=15;
	hn=autocrypt,cc,content-language,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:mEVZtgN9xp9enj3ESzhGpn0wC46qRx5dU6OQ/PHkH4U=:F7FYR23WYtNfm/2x1SlQflSQvbWlzX1WIM1XhUz6FHU=;
X-ME-Sender: <xms:JdMfa74NxX1fNBB3rTRF3c99gEHymIU0W1dDEcckhs7rYpZC_c6gtQ>
    <xme:JdMfaz-P3Da--Q5EW5H4ZFUaeH2bCYY4CYtQL5NA-ko8JYGyaWux9dzAbOjPGjIRK
    aQ2Ho2XXbEZeOpBcy-4W4igkX9gULZ1QKYr1yYl0JSQ8365J2u0>
X-ME-Received: <xmr:JdMfa9FvzZCtLhrASGMHo2yxjvR4-d6wlYOfhtLVr7UwRPsSAN6_EuEs1KYlD1Ygsjef8aTDbuS9BOzks2k0SJiBqFG_Kj47XA>
X-ME-Proxy-Cause: dmFkZTGldmdKLy86EezugTTAFYCJ3JWHqXCXmvJbY/ETAgC7aJscwn1vB8jbIiALZIZKmQ
    Qa/tfTpicB1VnWU6tbu0hdNAtKGQSVK+aH+JbfUGfhrt3/dG/2YNqDFMrivYeCWjRX8jvx
    E9J8ZXYtGstrikPz/jTt6Fhd42NCTdWjkN/TZeumyhagstwHkOkOPst8b6xqlqz3S1pefB
    mtpSf/wY4MPJvnz9DI4cQeIb20giU/0Mh5uTJg1lh8i8CaRS6PeS3DcaJYmD+neUk2WrC1
    OsBD+UoSWe9NnUs/m5dnNlV3TYFXfAIL7GrPq8MHiDIzvuNKZwwd8d5/N2kwGPNyHCJ/Qx
    wFEVNuWc1t1otkPMTXcUG4aV3S0La/E1S6cGfo23/0DBshA+0FsuPYxLY+eYgaGBEWV5fc
    Gq2CQwXuvK+glx6Z2CgWRgczaNFbRfm+XEm+elFgBbwD6X6v0OMRWdwl3D2RB2wdsNYsul
    oh8Akwpvr6tPOHZfsR2Qg0yxcUZ2LnKgexdWglldNnFWx33ENJ1MjUXKWqsY33tvvb1ZnI
    pXSw34y4nDTAbxiDZkv0tJzktIxIwLmIkuvPkaZqV26HwNEhsrO8VBAB3MQosrOzNfU+I3
    NEgCTp9xks8rKlKc2mrGeizKvj10v0adVgrAMvYCl0Gcu2oFNKMPC3JH0ljg
X-ME-Proxy: <xmx:JdMfa4XZnGUie87ehW5_ssnbJ9tAX7pzc_TWWTBW9oZmPSJ7klbddw>
    <xmx:JdMfa5-Ekp810lACUiFMLOf523S1WaV_4DfhaSGOHGqCU9mca88K3A>
    <xmx:JdMfa15ij3sIGr9c4h8j0kfWy9HXBtJmxEETHLres-uJM5qVXDWgBQ>
    <xmx:JdMfaykYkCobNMEOPW-MnaAnd89CMr5tUfBfuElhbaUnjwn8KXwoAA>
    <xmx:JdMfawnGQvedzEzIDSct1PKQTIZeEWLfytpE_2hczdsYFrlWZWZnYPzY>
Feedback-ID: i001e48d0:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 06:29:38 -0500 (EST)
Message-ID: <52fe27d3-e926-4282-b145-e0dae8b42310@invisiblethingslab.com>
Date: Mon, 14 Dec 2026 08:29:35 -0300
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6] Add VIRTIO_F_DMB (Device Memory Buffer)
To: Jasper Wise <jaspwise@amazon.co.uk>, virtio-comment@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
 Parav Pandit <parav@nvidia.com>, nh-open-source@amazon.com
References: <20261109143451.60558-1-jaspwise@amazon.co.uk>
Content-Language: en-US
From: Val Packett <val@invisiblethingslab.com>
Autocrypt: addr=val@invisiblethingslab.com; keydata=
 xm8EaFTEiRMFK4EEACIDAwQ+qzawvLuE95iu+QkRqp8P9z6XvFopWtYOaEnYf/nE8KWCnsCD
 jz82tdbKBpmVOdR6ViLD9tzHvaZ1NqZ9mbrszMXq09VfefoCfZp8jnA2yCT8Y4ykmv6902Ne
 NnlkVwrNKFZhbCBQYWNrZXR0IDx2YWxAaW52aXNpYmxldGhpbmdzbGFiLmNvbT7CswQTEwkA
 OxYhBAFMrro+oMGIFPc7Uc87uZxqzalRBQJoVMSJAhsDBQsJCAcCAiICBhUKCQgLAgQWAgMB
 Ah4HAheAAAoJEM87uZxqzalRlIIBf0cujzfSLhvib9iY8LBh8Tirgypm+hJHoY563xhP0YRS
 pmqZ6goIuSGpEKcW5mV3egF/TLLAOjsfroWae4giImTVOJvLOsUycxAP4O5b1Qiy+cCGsHKA
 nCRzrvqnPkyf4OeRznMEaFTEiRIFK4EEACIDAwSffe3tlMmmg3eKVp7SJ+CNZLN0M5qzHSCV
 dBBkIVvEJo+8SDg4jrx/832rxpvMCz2+x7+OHaeBHKafhOWUccYBLKqV/3nBftxCkbzXDbfY
 d02BY9H4wBIn0Y3GnwoIXRgDAQkJwpgEGBMJACAWIQQBTK66PqDBiBT3O1HPO7mcas2pUQUC
 aFTEiQIbDAAKCRDPO7mcas2pUaptAX9f7yUJLGU4C6XjMJvXd8Sz6cGTyxkngPtUyFiNqtad
 /GXBi3vHKYNfSrdqJ8wmZ8MBgOqWaaa1wE4/3qZU8d4RNR8mF7O40WYK/wdf1ycq1uGad8PN
 UDOwAqdfvuF3w8QMPw==
In-Reply-To: <20261109143451.60558-1-jaspwise@amazon.co.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

On 11/9/26 11:34 AM, Jasper Wise wrote:
> From: Alexander Graf <graf@amazon.com>
>
> Virtio devices assume R/W access of guest RAM to perform DMA into it to
> access its virt queues and data to operate on. This basic assumption
> leads to multiple problems:
>
> Confidential Compute - In SEV-SNP or TDX, the host has no direct access
>                         to all of guest RAM. We work around DMA access by
>                         having the guest limit DMA access to a common
>                         shared memory window between guest and host
>                         (swiotlb).
>
> Vhost-user - vhost-user backends require access to all guest memory, not
>               only the memory they are actually supposed to access. This
>               is fine for trusted backends, but if you want to limit
>               visibility into guest, you need to do weird stunts like
>               bouncing memory in the vmm [1].

 From the Qubes OS side, we've been working on virtio-gpu on Xen (with a 
vhost-user backend + a frontend implementing virtio-mmio on Xen PVH), 
and it turns out we also have a need for a fixed region… but *not* for 
restriction, rather a pool/arena region for performance.

Our use of Xen grants already restricts host visibility into guest RAM 
to only the regions the guest specifically wants to share —dynamically— 
and the Linux kernel already has DMA hooks for virtio devices that grant 
the memory used for virtqueues, payloads and so on to the backend 
("host") domain.

However, we ended up hitting a performance wall using that model as-is: 
the gpu backend was constantly mapping-unmapping the payloads (command 
buffers and such) through very slow hypercalls. And to fix that, I've 
implemented a custom pre-allocated arena region, which is… weaker but 
vaguely *related* to this proposal overall I think?

(In our case the pool is owned by the guest driver, which writes pool 
base/len to MMIO config region on probe. The backend uses that to 
eagerly map that ahead-of-time and share with the frontend, which reuses 
the mapping whenever a payload address falls into the mapped region.)

> To restrict DMA visibility, virtio-iommu allows the guest to open specific
> windows into guest memory to the device, but it comes with its own bag
> of problems, such as dynamic allocations and complicated device <->
> iommu connections that need to be represented reliably.
>
> Instead, introduce a simple mechanism that lets a device communicate
> through its own dedicated shared memory region: Device Memory Buffer.
> A device that offers Device Memory Buffer exposes a shared memory
> region, owned by the device, in which the driver places the virtqueues
> and the buffers they reference.
>
> Once VIRTIO_F_DMB is negotiated, an imaginary per-device IOMMU
> translates bus address N to position N in the region, for every N from
> 16 up to the region's length, and translates no other address. That
> covers the virtqueues, the buffers, and memory a request refers to, such
> as the backing pages a GPU driver attaches to a resource. To process
> virtqueues the device reads and writes no guest memory outside the
> region. Addresses that are protocol messages about guest memory, such as
> balloon page frame numbers, keep the meaning their device type gives
> them.

..but we don't want it to affect the backing pages of guest blobs 
(virtio_gpu_mem_entry), those deliberately come from arbitrary guest 
userspace applications (I have in fact proposed spec changes to upstream 
what we're doing there[1]).

We only want a fixed memory pool to avoid dynamic share-unshare 
map-unmap churn right now. It would be nice if we could somehow fit our 
use case into this proposal if it gets accepted and implemented, to not 
have more than one fixed-pool-shaped thing in the API surface! but this 
difference is making that seem a bit difficult.

If you have any ideas on how that might fit into your design, please 
tell me!


[1]: 
https://lore.kernel.org/virtio-comment/20261124211931.809982-1-val@invisiblethingslab.com/

> Without VIRTIO_F_DMB, a driver passes physical addresses, or addresses
> that the platform IOMMU translates if it negotiated
> VIRTIO_F_ACCESS_PLATFORM. VIRTIO_F_DMB is an exception to both for the
> addresses it reinterprets.
> [..]


Thanks,
~val

