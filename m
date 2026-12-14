Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259784;
	b=a9isR3/OXHEhI/8NfDgElvvw74fZnFfoWkfZ8ek1VxQsC8N1lZSIuICc5mtkpVbnsmaR
	 3JxGJ8VRCMtHSaAGnHaVrUGNygPUfG2LczUALY2HcX2IgrcxqFGqIoGSaNtTNx5JdGW2d
	 tx+Bin/6bakZm/cnyOiTnE37e5bPtXuQ+L13+nbU16nx9WFeaniBxIS6S3NdLDT9AcBOP
	 T6csvddA2rl+uoK7ihQC84oz5dONe4mNegoaggtrpXs81iGjzo40RRoE9p9qX+J77tHuS
	 LFFEQQEpXvWa4hrWfSCGv1Y8VUljfdWSjg6vZKZ79gPTm15Oq2sDAw+5zqpjPch1sTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259784;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jAAHhxddi6g+tzVPP95tdlXvBXH8bA011CPDGZMW728=;
	b=rUZuzZIVefDaesJP1529Z7mXMocX8oD0WVRfRv6SxDHPq7HL3X9XMo15MS0aJr64Y7Uc
	 773PfLHghoJUstbEEZI+m7CEF1HosKzkl4yGfGpx9CWx1pbdWNTnUILtN5vFR9ywvraEs
	 TcMnR4bmWAZdO2yn8ISrVSba68p136oOnn1S5L1cHKDmJ4XzkmauqPQFZimZ9v5sqZ02v
	 dNFBRl/CKcGIDJk4rW7xAuHwKDhSN6wpGfhhXyCGgsaLJc2Qmg9KnYyM/Pe+rJ8Tfg1sw
	 y2HjWNzS25f6Ov8T/jYHflPrdzuT0x0+fRTnyqQPJcqLgX+mx3ialKhg0wn2AlfYq4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=invisiblethingslab.com;
	spf=pass smtp.mailfrom=invisiblethingslab.com;
	dkim=pass header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=C3mlMDd1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=M0CmMrju;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3846073C90
	for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 14:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D3846073C90
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=C3mlMDd1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=M0CmMrju
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7B5481400266
	for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 09:49:42 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Mon, 14 Dec 2026 09:49:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	invisiblethingslab.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797259782; x=1797346182; bh=jAAHhxddi6
	g+tzVPP95tdlXvBXH8bA011CPDGZMW728=; b=C3mlMDd1blvKS7VO99hQQpfBzv
	ExRdDIXVFIo5B7dwbG9SlSWRnUmjWuhXwWE0Z9N8mE4x3IhvPeoAs8z1l2SueT4o
	NMxhfJJAiaKf4zgt+LOL9mvKSTqTPDPKH7e0kUY6nta4VhesSOElzi4j8W/XBMaG
	k2LKdAByHC9ChsuqD1bAQ52FdvjPFjMEv2cB1m/GVKir4uKUhoFVllpsQL9AlW+T
	Rw5nH0RAkFwIvuRcRWnA0DuJszW/JtlfNNTF9jhBr+Iy6G4SJvbNw+FFyIZJvhm8
	/YY6ThZY46Hjr7rmOK3zrBB9Iw+iO24VOWvnSrFCXUTg7NxbrzyRi6M26h3w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797259782; x=
	1797346182; bh=jAAHhxddi6g+tzVPP95tdlXvBXH8bA011CPDGZMW728=; b=M
	0CmMrjuWg0W458KEe7zj1Iyas78pCIHfVdu2RPT79KOPm5DmiC/bjoay4tErYV/V
	92SjL6hQcZPZyh2yGPNNBAJlKFRR34j2QD41SsbakpGf4cLfmt4ytpoPPr/GNm2b
	wslw7ZKSbBvIDeG2pOO2BAmbXFwEqeNVIlcuMm2xbE90Srvh7VnkS99qKYTT36FL
	r5C7I4hR9mec/u2QHgh+9nchc0cgpP5sGxEcd34naXfWGphnMYRCeGPVSrfx2fQ8
	BbFn+BzyrEaUfQX2ZgDrJ/p4teYmUj1O2xMdBq6pmdJE3C6uh5FgEwHA0Bq11FYM
	/DQbOeEyndounX3F04TuA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=invisiblethingslab.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797259782; d=invisiblethingslab.com;
	mf=PHZhbEBpbnZpc2libGV0aGluZ3NsYWIuY29tPg==;
	rt=PHZpcnRpby1jb21tZW50QGxpc3RzLmxpbnV4LmRldj4=;
	s=fm1:rsa-sha256:ECjGeT8AGaNsPCgSAufHOTDvRIKC0K5ygOcdcyM/Ns0koch
	0R2r+Xy9nkbQcoCZY9Jp8wqTfE1p4EqABBXbmCA8JkWm9QivpjHip8Ky41EDgLJO
	farErEm/NB9p000ZcWXT9FW+T4g/JRg42cC+oFDqcVJ5FPPQXfmxrCrLYwdAKzhC
	B4A9fwFfNX2bUBQKup3GDinH+U3FDg1g5bh8HjR+NXv4q/WSccFZwk30JPtA4SLh
	F7RboTFXhHgbecVb+W8ZaDMwTyPKfHNejtS8YzIKTo+NX/Cvv9B/SpAfhxt86T85
	KjHuD8XFehXqIdC3VrOPGpM7OZQ8AgUc48UeLAA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=15;
	hn=autocrypt,cc,content-language,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:/PQzWVPz2SuAdxaUoi7Fd0xoY7mSPsYMYKurL2Dsffk=:i9q07RvgAV9tRkV8qb7227xFF0lDRa19YMOOG9PlwUw=;
X-ME-Sender: <xms:BgIga74Y_Ol_rJS_pqCDuEv1d5ZteBHCdTmxbwW1W74ESIffwSANqQ>
    <xme:BgIgaz8-LuLRxnXIPYhn2GQ9fqqYkmlOs4EZnZ45h3BvfceFmZvaSbmv3gdepD8UC
    Dd_IwZYTEnj5bAdPjbA4z4QeFm3JFEvkahYtiF7QodyV078fmRt>
X-ME-Received: <xmr:BgIga9HyzjlwBqVfK_rlaoKl27pvLn_l-N6c91pTmTbLdNW_H_llSLFVfy48AAeq-6VqSDivdryldse5i-Fwimx2_PCsgQbeIw>
X-ME-Proxy-Cause: dmFkZTFMXbOYJ603RO/c8LBYwprx7A99XNnGYOHTjadz7kILshOML6pRdVTHf2Foe+7YMq
    Ir+37vQoj3nq6BXK8Gk6cFRJV9sx8E5eJn5KRvSpOG+K1abpVlL/SjqRGD7MxG+SinansY
    bg1VPXBkwOOVgBTXYLFev1wooYDITU2y+GnRRPHs611AdTH3rVYzxStqSIo5RNdBVxP5Z4
    m9ZLp+lfFmMAwb9BOLKPgDBevoKVaFSXoQVAIOk8UUKrmLkzs/BqzBVKz1vyAooUb7RcT5
    qgvrtni33Wfjfyj1l0UM9eZlaSrmqB8tHew7Pd/+45aKwxCbFziBDLqKGgZxFupIw5Lpqb
    ExHTzde8D7v8bD/5OdmjHzCExJfZ2WAeRHFr252/izaZ5fwEMPKu0Y/REuktNyVyvo+ZIQ
    NQmTAcZOE/8NESiSGefyVMqMqc8UlO5eP9P5COJkwD7r1sHb/GI0SDHDoQTU/40ipTgnsA
    AelV39VSazR8Akp+ywOkzzJs94eFAhG0gqcThcKuVX4AJvM5laC6n6o3dTq3B0sVY2G3oV
    +T1oxkkX5MKkh//+F2MCDGU1AWCcEFGZFqGlntLoKSdsnbufgHEOYzT83D0+/esNcVKKCZ
    NB9KWbOI8to6DEz1upZi1koIPOWf08fFC35NzHNENwlls525Des5UTv8wkgQ
X-ME-Proxy: <xmx:BgIga4Wg83q13sZ6ksSN4KPXmRZT61ck3MkUxHKjt3zKsL6so_Os8A>
    <xmx:BgIga58_TyCarKj67oENZgcJLW-rJSOcNFs4skjZbfRFtIqrpM8ljw>
    <xmx:BgIga14B7T9puWTr-pemvSlwQ_9XFM1qFlc_oPyNURhVPgdkh8zuBA>
    <xmx:BgIgaynLRncuOE6K84pQwUKSl5KkUhoFdUnSnTewAZ8BcEb7cNyCWg>
    <xmx:BgIga_IsCzl9kj0SxsyZ5jl2Wsm5pq_q5PlCAAb18yYavgYYuEhMqhJG>
Feedback-ID: i001e48d0:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 09:49:40 -0500 (EST)
Message-ID: <0ff91821-a9e8-4f42-9382-7553ba51a099@invisiblethingslab.com>
Date: Mon, 14 Dec 2026 11:49:36 -0300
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
To: "Graf (AWS), Alexander" <graf@amazon.de>,
 "Michael S. Tsirkin" <mst@redhat.com>
Cc: "Wise, Jasper" <jaspwise@amazon.co.uk>,
 "virtio-comment@lists.linux.dev" <virtio-comment@lists.linux.dev>,
 Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
 Parav Pandit <parav@nvidia.com>,
 "nh-open-source@amazon.com" <nh-open-source@amazon.com>
References: <20261109143451.60558-1-jaspwise@amazon.co.uk>
 <52fe27d3-e926-4282-b145-e0dae8b42310@invisiblethingslab.com>
 <20261214063253-mutt-send-email-mst@kernel.org>
 <b656fb5f-cbe7-4c17-ba0c-37667dc085dd@invisiblethingslab.com>
 <20261214065305-mutt-send-email-mst@kernel.org>
 <24795351-4d20-4ad2-a08d-72ed50dd9657@invisiblethingslab.com>
 <20261214073036-mutt-send-email-mst@kernel.org>
 <bc725f93-6cd8-41cb-9669-0b5a3e2cef25@amazon.com>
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
In-Reply-To: <bc725f93-6cd8-41cb-9669-0b5a3e2cef25@amazon.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/14/26 9:40 AM, Graf (AWS), Alexander wrote:
> Hey Val,
>
> On 14.12.26 13:34, Michael S. Tsirkin wrote:
>> On Mon, Dec 14, 2026 at 09:10:17AM -0300, Val Packett wrote:
>>> On 12/14/26 8:53 AM, Michael S. Tsirkin wrote:
>>>> On Mon, Dec 14, 2026 at 08:51:58AM -0300, Val Packett wrote:
>>>>> On 12/14/26 8:33 AM, Michael S. Tsirkin wrote:
>>>>>> On Mon, Dec 14, 2026 at 08:29:35AM -0300, Val Packett wrote:
>>>>>>> Hi,
>>>>>>>
>>>>>>> On 11/9/26 11:34 AM, Jasper Wise wrote:
>>>>>>>> From: Alexander Graf <graf@amazon.com>
>>>>>>>>
>>>>>>>> Virtio devices assume R/W access of guest RAM to perform DMA into it to
>>>>>>>> access its virt queues and data to operate on. This basic assumption
>>>>>>>> leads to multiple problems:
>>>>>>>>
>>>>>>>> Confidential Compute - In SEV-SNP or TDX, the host has no direct access
>>>>>>>>                             to all of guest RAM. We work around DMA access by
>>>>>>>>                             having the guest limit DMA access to a common
>>>>>>>>                             shared memory window between guest and host
>>>>>>>>                             (swiotlb).
>>>>>>>>
>>>>>>>> Vhost-user - vhost-user backends require access to all guest memory, not
>>>>>>>>                   only the memory they are actually supposed to access. This
>>>>>>>>                   is fine for trusted backends, but if you want to limit
>>>>>>>>                   visibility into guest, you need to do weird stunts like
>>>>>>>>                   bouncing memory in the vmm [1].
>>>>>>>     From the Qubes OS side, we've been working on virtio-gpu on Xen (with a
>>>>>>> vhost-user backend + a frontend implementing virtio-mmio on Xen PVH), and it
>>>>>>> turns out we also have a need for a fixed region… but *not* for restriction,
>>>>>>> rather a pool/arena region for performance.
>>>>>>>
>>>>>>> Our use of Xen grants already restricts host visibility into guest RAM to
>>>>>>> only the regions the guest specifically wants to share —dynamically— and the
>>>>>>> Linux kernel already has DMA hooks for virtio devices that grant the memory
>>>>>>> used for virtqueues, payloads and so on to the backend ("host") domain.
>>>>>>>
>>>>>>> However, we ended up hitting a performance wall using that model as-is: the
>>>>>>> gpu backend was constantly mapping-unmapping the payloads (command buffers
>>>>>>> and such) through very slow hypercalls. And to fix that, I've implemented a
>>>>>>> custom pre-allocated arena region, which is… weaker but vaguely *related* to
>>>>>>> this proposal overall I think?
>>>>>>>
>>>>>>> (In our case the pool is owned by the guest driver, which writes pool
>>>>>>> base/len to MMIO config region on probe. The backend uses that to eagerly
>>>>>>> map that ahead-of-time and share with the frontend, which reuses the mapping
>>>>>>> whenever a payload address falls into the mapped region.)
>>>>>>>
>>>>>>>> To restrict DMA visibility, virtio-iommu allows the guest to open specific
>>>>>>>> windows into guest memory to the device, but it comes with its own bag
>>>>>>>> of problems, such as dynamic allocations and complicated device <->
>>>>>>>> iommu connections that need to be represented reliably.
>>>>>>>>
>>>>>>>> Instead, introduce a simple mechanism that lets a device communicate
>>>>>>>> through its own dedicated shared memory region: Device Memory Buffer.
>>>>>>>> A device that offers Device Memory Buffer exposes a shared memory
>>>>>>>> region, owned by the device, in which the driver places the virtqueues
>>>>>>>> and the buffers they reference.
>>>>>>>>
>>>>>>>> Once VIRTIO_F_DMB is negotiated, an imaginary per-device IOMMU
>>>>>>>> translates bus address N to position N in the region, for every N from
>>>>>>>> 16 up to the region's length, and translates no other address. That
>>>>>>>> covers the virtqueues, the buffers, and memory a request refers to, such
>>>>>>>> as the backing pages a GPU driver attaches to a resource. To process
>>>>>>>> virtqueues the device reads and writes no guest memory outside the
>>>>>>>> region. Addresses that are protocol messages about guest memory, such as
>>>>>>>> balloon page frame numbers, keep the meaning their device type gives
>>>>>>>> them.
>>>>>>> ..but we don't want it to affect the backing pages of guest blobs
>>>>>>> (virtio_gpu_mem_entry), those deliberately come from arbitrary guest
>>>>>>> userspace applications (I have in fact proposed spec changes to upstream
>>>>>>> what we're doing there[1]).
>>>>>>>
>>>>>>> We only want a fixed memory pool to avoid dynamic share-unshare map-unmap
>>>>>>> churn right now. It would be nice if we could somehow fit our use case into
>>>>>>> this proposal if it gets accepted and implemented, to not have more than one
>>>>>>> fixed-pool-shaped thing in the API surface! but this difference is making
>>>>>>> that seem a bit difficult.
>>>>>>>
>>>>>>> If you have any ideas on how that might fit into your design, please tell
>>>>>>> me!
>>>>>>>
>>>>>>>
>>>>>>> [1]: https://lore.kernel.org/virtio-comment/20261124211931.809982-1-val@invisiblethingslab.com/
>>>>>> So what is wrong with just mapping this pool in a viommu?
>>>>> Xen grant-dma-ops is already our "iommu"; mapping the pool is not an issue.
>>>>>
>>>>> I'm talking more about the entire concept of having a fixed pool/region
>>>>> that's negotiated between both sides, and having the kernel allocate
>>>>> virtqueue payloads from it.
>>>>>
>>>>> So far, Linux has been using straight kvmalloc/kmem_cache_zalloc/etc. for
>>>>> all of it — I have custom local patches that do gen_alloc from the pool, and
>>>>> custom MMIO config regs to negotiate the pool.
>>>>>
>>>>> DMB sounds similar because it also negotiates a fixed region (but provided
>>>>> by the device as SHM, not by the guest), and so it would also involve having
>>>>> the guest suballocate from said region?..
>>>>>
>>>>> The mail above says "virtio-iommu allows the guest to open specific windows
>>>>> into guest memory to the device, but it comes with its own bag of problems,
>>>>> such as dynamic allocations". Well, we also have specific windows into guest
>>>>> memory working just fine, and the dynamic allocations turned out to be a
>>>>> problem indeed — a performance one..
>>>> So ... don't do dynamic allocations? What is forcing you to do them?
>>> I've just said that Linux has been dynamically allocating from anywhere
>>> since forever, and I have patches to make it not do that, but that
>>> inherently involves negotiating a fixed region with the device backend.
>> This is what I do not get. What does the device care? Give it an
>> address, it will access. Where does the need for negotiation come from?
>>
>>> No
>>> one is forcing anything, I'm literally replying to a proposal that involves
>>> standardizing such a fixed region because I would like to reduce
>>> non-standard modifications and standardize/upstream what's possible.
>>>
>>> You have not offered any ideas on how that could somehow be done without
>>> modifying the spec, only short dismissive "just do X" replies without
>>> understanding the issue.
>>>
>>>
>>> ~val
>> Sorry if this sounds dismissive but yes, I absolutely don't understand
>> the issue.  I can just let it be, or you can try explaining and maybe I
>> will see a way to extend this to cover your usecase, or suggest a
>> simpler way for you.  That's up to you.
>> Or maybe Alex understands and will answer.
>
> Reading through the use case, it sounds like its semantics are very
> specific to the virtio-gpu use case: A pre-allocated memory region that
> both host and guest share for a specific subset of operations. It's
> slightly different from what DMB targets (a pre-allocated memory region
> that both host and guest share for *all* memory access).
>
> Since the semantic is tied to individual commands/buffers, maybe the
> solution you're looking for could also be tied directly into virtio-gpu?
> If you're interested in a pre-mapped shared memory region, would an SHM
> region that is defined as "memory is always backed by the host" work?
> Then the host could optionally provide one as part of its virtio-gpu
> device and the driver could then choose to consume it for the buffers
> you wish to put into this region instead of your general purpose address
> space.

Yeah, that makes sense!

It could be "just an SHM region", and if DMB support lands, the same 
driver modifications could potentially handle both cases…

Thanks!
~val

