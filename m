Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249124;
	b=q7Qoxz4UeZdDbUU4henfZZdowiMSQJ4T08Q9fQBpc0p9X74KTUAsMg9D2nRRxaf1v2i2
	 c3BNIJzTuoPEsr/Q46Re6Xx0F0rjwQYMcmTWjBPxPcQ/zYCIuBVPJqLS8wyZfaUuGY7YA
	 JJ+GnfSW2onRYh+JagFl0rrEJ8bNhdfqexj7JmNcWrbg7PN1ThB39jfmLyt3gBZFdNzTV
	 Mm7iqWxrivqgBuO9KmmMhzQGP3ZvFhXD4Ufn6aZSlNWe+euO+LjOxmI6pWy7jMlGI5sLP
	 p7d66I96Vva8ij23lD6MC/MBQhLmYHdEOYMssORD0qVNbNN4IV2uIN8h2jDp3dq+jGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249124;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EOryBc9/uGHc8d9d4KmbmzU9FiBGRZoEHdfASCYCUDM=;
	b=m9jORFNkxjmJLBG3Tx7DZmrrPG0LnqyFwZpw9VfADqWgdxNgJrz4n603Qa3H0sYHV7kz
	 UCYS2Bh+MePxdgxAxBBDCnyp3LQumOcLypOUBlRH1eIHtMSCY3krEovjhJs+h7HIMJ6HG
	 sl16qbT6I3xYLmP5BEevyLBTZlhXRbgMfGmhKMt6TPRDuBY3vuTNU1EaraPEMytbbe5np
	 0MgPgmw9yaHlnH5HhdRV0USC3L4ckQa9pcNolSe8DKVToCn46mPd21k1UUk8vjrqJUWUG
	 xqJJQLrehm4OooK7ny6hKUouzSp+SdAKzOT0NYSNo1ygIf5Wp9JMdvCoaNCkNsfJOIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=invisiblethingslab.com;
	spf=pass smtp.mailfrom=invisiblethingslab.com;
	dkim=pass header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=OYD9CqnO;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NMwhoO7P;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BD9606A32F
	for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 11:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02BD9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=OYD9CqnO;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NMwhoO7P
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 5EBFC1D00C14
	for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 06:52:03 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 06:52:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	invisiblethingslab.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797249122; x=1797335522; bh=EOryBc9/uG
	Hc8d9d4KmbmzU9FiBGRZoEHdfASCYCUDM=; b=OYD9CqnOXgmy71rgekvFQcaNqt
	euYMIfJAQt0kvL5NhwCUKQCAB6+c9dTWWawtHYm1UTyaWZ/wMQO7vsfw4XjGHcBf
	Ng5qmVZaIhKOrUKtBAZ/wot+amFbVVVSMwLwwWuTnDV/glGy9ksDxwgQTf4zEzZR
	dm7Jd/TG5uzQNwN39YBjwvj23rbsnJ0t79aGBGqewWlfi6bFxpf+5p1aA0FAktTx
	l62fPYwDauD2s7qvrDNYtGyzMpOueGmmWg47lzBhxBH9R+wVc5ET8+EuVEH1q8j9
	1f+z0f4+aramWS8VE3GdTBXEH5jZObS5BpkQcX1ocqHeDdiDP8zqpbwTuq7w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797249122; x=
	1797335522; bh=EOryBc9/uGHc8d9d4KmbmzU9FiBGRZoEHdfASCYCUDM=; b=N
	MwhoO7PvEf6Maf6yF6lw3gnAL6o9ihwERfCGCijL5VbBHt1mvlj8IP2gD3Aya5/5
	pi+48Ktsl52MXtW/xPw94Og5gk0c8v9gpGIqWDnTCpeFBg4W5iLVp55Uv1Jd8rnf
	rEUrjxxMPM3tNyBN8ufy5VG1bIpzqcQ36hECp+5jigFU7lIY9KPOeaL8Fmzfzwhq
	6RHLYl1+Y9b0+Wy/R/rYD2Fz4pN5fTrnP82Be5RZ6vJ4kIZSOJGny6FNPFfNNqCV
	NgQY45l5skICAJoISoLgNrdr2+fau7HSNh6joYmphj1KpXpv15EYkd1m82HyCBqz
	Pm+yu+VcDn21Wcp4S4WJA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=invisiblethingslab.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797249122; d=invisiblethingslab.com;
	mf=PHZhbEBpbnZpc2libGV0aGluZ3NsYWIuY29tPg==;
	rt=PHZpcnRpby1jb21tZW50QGxpc3RzLmxpbnV4LmRldj4=;
	s=fm1:rsa-sha256:FQd11RLK7PfQ+J9lQAZPmN2rteRp2kA5jXmJNiQVoIsZ0zb
	YOxFCP7/0MdoTZXZFQ67HbiziFUXJffZ5TYvHP7Igw5ecBNM8S6mFjzK9A1mkVq4
	UEf6xV/xFi7iKlLytqQ00vVxjvwcgg5rd0QkymTKU6+WcWI20oVauCGzR+oNPTjr
	Vtq9kL5ViQXADzZIgRRo+4EvdB8UXkuAErxtKC6XITVctqzcAzYvx9hOdqxUbuef
	Ehoi5g0+PWNDuxoaYLLfdZRFeOjFrBfKmfmrxaVbbaSfDyNyzBBcxNid5jhbuCED
	HM0OqIAuHjKRk2pTj5IFnxrWg7aD7P8WZFToHAg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=15;
	hn=autocrypt,cc,content-language,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:yeZiLXgOTVTLISfi2J40lB5SchxgaPO0BEDTUMslwbg=:UJ0yp3bPm0r9WfOiJdMBA8/DbDefg5gl4AUGnVM7FCE=;
X-ME-Sender: <xms:YtgfaxQHAdcidEmzieWLcTpWijltDWI1dYt5C_oq-GIUuSW6FX9jKA>
    <xme:Ytgfa938sIYae7dfgkET3vTI60fr_q6jpB5q2pOL5bB2v9yxsL5taBpUAAHwMQdru
    H-bE_eanGyr_YgxPNqLGxUpQ2X1gNqgPlwg9IFEaXIscj3yD4TR>
X-ME-Received: <xmr:YtgfaxcQZHqW8yerG548kbLSfqBNiBvlqx3tihqV4huH87G-a1Ji8X-4ghaLIHbUYd6TYFArRY9RpbHE_VwYsxcLeYKU7Gripw>
X-ME-Proxy-Cause: dmFkZTGFGF4hbNEkK+hWi7yuZnH0T3V4B0pfnxZ3madDX0pVViUYj2xs1nWiYjxyw/QvVO
    owyWFnC6Je8aIZsO3UHlS0WxNvllvAGqFscNyHpaPGC8PySnf2O8Ohmp6x0CW0SnMTJuJg
    I7qH7+0E1LNJSb7qBeIxUPueN888+jyt8+b1gJmxscknpWACqf+OiMVn7bOvgTmxUvJAZT
    mICjv2SP7lAa9oO4rAtrHfQzl03uA7Qev/8dfaiHcsG03lqNYYPOhnAq+ibz7gnEvBhTWC
    NNq2F9F8NGYSK1UpNlDF14I1KUiXdb2EZLUl9U5isuxA0DeWKExgYJpboX921WMIIkhQjr
    YcqPWkQM24hV6RW3FYt6/W1CmsEfHh30lZc45fgawOsBIHrX6/20Ci0kPecqAbiNM6kxDq
    hmZaimRIfxjv/nMZ7w9n7saIU4aFxdVyEd0oqOoJORSWu4qP4+ZTUZsti0BGyeEBG/GTRe
    HTN94Gg6M8hI4yyAM/ACFp8w8ev7xqISWjhvEUsm4egCQ2+ROSjbfIMMQzI6B75FMm6eQw
    PBKUzajQwNAWL/RLyHhCUL+xbJdfRNEvOYtbRPWai4s2xbTXKBwBt8AW6Z2gh/vJN/V0FF
    sRcKi9YEGJnm/jESuiickO54Rag0j93gQtntzT353OGzp+uLMuc/tnvmf0yw
X-ME-Proxy: <xmx:Ytgfa1P7RaNZR9NBAqVui19T0H2IXtQXtL-XeWMCTvlU5SlCspa4Ng>
    <xmx:Ytgfa1X93KKjZ5gOVWpMTP8nGhwStNEVhW2FDNPe53jOr3Atc6HOGg>
    <xmx:Ytgfa9xLgObVl-4m5ttVaAbQyDxueUuD2Eyb1f4RqOmrLS6kgNX44w>
    <xmx:Ytgfa8-2EqllHhaq3LH4omoPjcm_ctCC6Srnbmm5jlKAd5VHvdhWdg>
    <xmx:YtgfawiZAzdEQFN-1hR8-uz4CSusM5WjNEIK53UXeFxTRYLLaMEIfqJf>
Feedback-ID: i001e48d0:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 06:52:00 -0500 (EST)
Message-ID: <b656fb5f-cbe7-4c17-ba0c-37667dc085dd@invisiblethingslab.com>
Date: Mon, 14 Dec 2026 08:51:58 -0300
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
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jasper Wise <jaspwise@amazon.co.uk>, virtio-comment@lists.linux.dev,
 Alexander Graf <graf@amazon.com>, Jason Wang <jasowangio@gmail.com>,
 Stefan Hajnoczi <stefanha@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
 Parav Pandit <parav@nvidia.com>, nh-open-source@amazon.com
References: <20261109143451.60558-1-jaspwise@amazon.co.uk>
 <52fe27d3-e926-4282-b145-e0dae8b42310@invisiblethingslab.com>
 <20261214063253-mutt-send-email-mst@kernel.org>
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
In-Reply-To: <20261214063253-mutt-send-email-mst@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/14/26 8:33 AM, Michael S. Tsirkin wrote:
> On Mon, Dec 14, 2026 at 08:29:35AM -0300, Val Packett wrote:
>> Hi,
>>
>> On 11/9/26 11:34 AM, Jasper Wise wrote:
>>> From: Alexander Graf <graf@amazon.com>
>>>
>>> Virtio devices assume R/W access of guest RAM to perform DMA into it to
>>> access its virt queues and data to operate on. This basic assumption
>>> leads to multiple problems:
>>>
>>> Confidential Compute - In SEV-SNP or TDX, the host has no direct access
>>>                          to all of guest RAM. We work around DMA access by
>>>                          having the guest limit DMA access to a common
>>>                          shared memory window between guest and host
>>>                          (swiotlb).
>>>
>>> Vhost-user - vhost-user backends require access to all guest memory, not
>>>                only the memory they are actually supposed to access. This
>>>                is fine for trusted backends, but if you want to limit
>>>                visibility into guest, you need to do weird stunts like
>>>                bouncing memory in the vmm [1].
>>  From the Qubes OS side, we've been working on virtio-gpu on Xen (with a
>> vhost-user backend + a frontend implementing virtio-mmio on Xen PVH), and it
>> turns out we also have a need for a fixed region… but *not* for restriction,
>> rather a pool/arena region for performance.
>>
>> Our use of Xen grants already restricts host visibility into guest RAM to
>> only the regions the guest specifically wants to share —dynamically— and the
>> Linux kernel already has DMA hooks for virtio devices that grant the memory
>> used for virtqueues, payloads and so on to the backend ("host") domain.
>>
>> However, we ended up hitting a performance wall using that model as-is: the
>> gpu backend was constantly mapping-unmapping the payloads (command buffers
>> and such) through very slow hypercalls. And to fix that, I've implemented a
>> custom pre-allocated arena region, which is… weaker but vaguely *related* to
>> this proposal overall I think?
>>
>> (In our case the pool is owned by the guest driver, which writes pool
>> base/len to MMIO config region on probe. The backend uses that to eagerly
>> map that ahead-of-time and share with the frontend, which reuses the mapping
>> whenever a payload address falls into the mapped region.)
>>
>>> To restrict DMA visibility, virtio-iommu allows the guest to open specific
>>> windows into guest memory to the device, but it comes with its own bag
>>> of problems, such as dynamic allocations and complicated device <->
>>> iommu connections that need to be represented reliably.
>>>
>>> Instead, introduce a simple mechanism that lets a device communicate
>>> through its own dedicated shared memory region: Device Memory Buffer.
>>> A device that offers Device Memory Buffer exposes a shared memory
>>> region, owned by the device, in which the driver places the virtqueues
>>> and the buffers they reference.
>>>
>>> Once VIRTIO_F_DMB is negotiated, an imaginary per-device IOMMU
>>> translates bus address N to position N in the region, for every N from
>>> 16 up to the region's length, and translates no other address. That
>>> covers the virtqueues, the buffers, and memory a request refers to, such
>>> as the backing pages a GPU driver attaches to a resource. To process
>>> virtqueues the device reads and writes no guest memory outside the
>>> region. Addresses that are protocol messages about guest memory, such as
>>> balloon page frame numbers, keep the meaning their device type gives
>>> them.
>> ..but we don't want it to affect the backing pages of guest blobs
>> (virtio_gpu_mem_entry), those deliberately come from arbitrary guest
>> userspace applications (I have in fact proposed spec changes to upstream
>> what we're doing there[1]).
>>
>> We only want a fixed memory pool to avoid dynamic share-unshare map-unmap
>> churn right now. It would be nice if we could somehow fit our use case into
>> this proposal if it gets accepted and implemented, to not have more than one
>> fixed-pool-shaped thing in the API surface! but this difference is making
>> that seem a bit difficult.
>>
>> If you have any ideas on how that might fit into your design, please tell
>> me!
>>
>>
>> [1]: https://lore.kernel.org/virtio-comment/20261124211931.809982-1-val@invisiblethingslab.com/
> So what is wrong with just mapping this pool in a viommu?

Xen grant-dma-ops is already our "iommu"; mapping the pool is not an issue.

I'm talking more about the entire concept of having a fixed pool/region 
that's negotiated between both sides, and having the kernel allocate 
virtqueue payloads from it.

So far, Linux has been using straight kvmalloc/kmem_cache_zalloc/etc. 
for all of it — I have custom local patches that do gen_alloc from the 
pool, and custom MMIO config regs to negotiate the pool.

DMB sounds similar because it also negotiates a fixed region (but 
provided by the device as SHM, not by the guest), and so it would also 
involve having the guest suballocate from said region?..

The mail above says "virtio-iommu allows the guest to open specific 
windows into guest memory to the device, but it comes with its own bag 
of problems, such as dynamic allocations". Well, we also have specific 
windows into guest memory working just fine, and the dynamic allocations 
turned out to be a problem indeed — a performance one..


Thanks,
~val

