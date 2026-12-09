Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850753;
	b=L5gyskHOW1LuaFzTR5AUtEJMa9BDg4yGn1zR1DGL5HD+1zKMzFN543c04TU0qAssQqth
	 ejHH59qgxU2/4pPmnvdxVfiTk/L7Z04iPZH8+DABEWQnG7WeOnLtaLzAv8XS/PWzUFP7Z
	 mmb6qUjI3o5k/YYoT16W7Uvf5p3iH5OICNWqdrN0rNeRJOdmVYVhnLsnXMjz2qn1cI9S3
	 uLfcXOEJbGD7l2ZJMTP6+KsnaiK081WJ5GLCNttPeStHgYNI1B0Vm7FwOtAVkFo+Ll8Kz
	 b7QeUcQt8XfqKjL+Gc1gdPIc+qAUHPfUR++CzYfYMqMtM8GyU7xc7DtgSeupgEuId+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850753;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=NmpfBS6tw4pzPH5W+zfHwQOYcKZEaLcgz8lJpwMJmks=;
	b=2bukHYfqLmSR5AoUF8T7/zdgXFRG20DWOWHlaBo2fB4PewOng+7UFfa2KFZTmODEdre7
	 9MDkBBjUDHpBSVA0SXAfY//XQimDVn7WLnj9bAMhdRtQszTPFpX+33ULA8j6KSZYD4gCE
	 tXE7ljx9eHEUXQIhKxhaMdJJpv6H+cYd5mdOSVXIR9+3R4mrYctdFoH0o9b+bLASkTOYe
	 ioAZfi0cdus9+p/l7RcOBpXkqWWpC37jFzqv2A1FuUgWbfO8Sd1Zzw8CK/UwekPNBdf2V
	 LFLfsHUZ3HatVg0zUCqzcB9Y6jIMGqkAvhD9Vsfj5uiRK7IXYZ3e6hYnaK1nTcArH5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R5aXRf0B;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524E5606A31A
	for <virtio-comment@lists.linux.dev>; Wed,  9 Dec 2026 21:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R5aXRf0B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796850752;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NmpfBS6tw4pzPH5W+zfHwQOYcKZEaLcgz8lJpwMJmks=;
	b=R5aXRf0B2ADwAjzI5Fe3FpF0tKwDuk4FnpcP+0Gy65MpKxdJj5MzFyryNWArGZTPbXZ51J
	YZtXGGYGZJcrLoMIzLXg3weBPAH8EeN7mU2GSOk1sf2i1qSambEmqBveGTqKio5L6ocZrh
	pT2kahCVmStP7do/a5MOEceqWewY8U4=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-551-vBIU-MeINQO80uRwsPyqtQ-1; Wed,
 9 Dec 2026 21:12:28 +0000
X-MC-Unique: vBIU-MeINQO80uRwsPyqtQ-1
X-Mimecast-MFC-AGG-ID: vBIU-MeINQO80uRwsPyqtQ_1796850746
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4517819CA46D;
	Wed,  9 Dec 2026 21:12:26 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 7479C18046D1;
	Wed,  9 Dec 2026 21:12:25 +0000 (UTC)
Date: Wed, 9 Dec 2026 16:12:24 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Peter Hilber <peter.hilber@oss.qualcomm.com>
Cc: virtio-comment@lists.linux.dev, "Michael S . Tsirkin" <mst@redhat.com>,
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
Message-ID: <20261209211224.GB82825@shajnocz.csb>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: p9ug1gh2a-7x-aXrZKdGE58JwEWDQF-z-ov2NZjZHDk_1796850746
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> This series reserves device ID 52 for vendor-specific devices and adds a
> minimal device specification for them, as suggested in the discussion
> of the QPSFI device ID [1][2][3][4]. The series supersedes the QPSFI
> patch [1].
> 
> The Linux DCP display driver series [5], to be updated, is planned as
> the first user. That driver is intended to be upstreamed.
> 
> As the device ID alone does not identify the interface of a
> vendor-specific device, a driver is not selected based on the device ID
> alone. Instead, a normative statement requires that the driver identify
> the device by platform-specific means before setting the FEATURES_OK
> status bit.
> 
> Requiring the identification only before FEATURES_OK allows for generic
> code, such as the Linux virtio core, which currently resets the device
> and sets the ACKNOWLEDGE status bit before matching a driver. Unlike in
> [4], the normative statement addresses the driver rather than the
> platform, as the platform is not a conformance target.
> 
> This series does not define an in-band identification of
> vendor-specific devices. Such an identification, e.g. a UUID in the
> device configuration space, could be added later through a feature bit.

Why not add this right away? In the absence of an in-band identification
mechanism there is a risk that out-of-band mechanisms could interfere
with each other. While a virtio-pci device might use vendor-specific PCI
capabilities as an out-of-band identification mechanism, virtio-mmio
devices have fewer options for safe identification (e.g. without MMIO
register accesses, which are not safe for probing an unknown device).

If the identification mechanism is out-of-band, what is the purpose of
specifying the vendor-specific device ID in the VIRTIO spec at all? What
I mean is that you can implement a vendor-specific PCI or MMIO device
driver that internally reuses VIRTIO driver code without ever requiring
a device ID at all. It uses a slightly different entry point to the
VIRTIO driver code that bypasses the device/vendor ID dispatch that the
VIRTIO driver code normally does.

I'm not against the approach in this patch, but it's a middle ground
between the an in-band identification mechanism and a completely
out-of-band approach, so it would be helpful if you could explain why
the approach in this patch should be chosen.

> [1] https://lore.kernel.org/virtio-comment/20261021180031.7175-1-peter.hilber@oss.qualcomm.com/
> [2] https://lore.kernel.org/virtio-comment/d4a11a65-ebed-41c9-8482-cf0ec94dce79@gmail.com/
> [3] https://lore.kernel.org/virtio-comment/CAAjaMXZgKGWL0dJJSh74Pf20EezY8zPOsSg1aNkp_ssvXuP7BQ@mail.gmail.com/
> [4] https://lore.kernel.org/virtio-comment/20261022091645-mutt-send-email-mst@kernel.org/
> [5] https://lore.kernel.org/all/20261126-jshekhar-v3-dcp-v3-0-f1e9d7505039@oss.qualcomm.com/
> 
> Peter Hilber (2):
>   content: Reserve ID 52 for vendor-specific devices
>   virtio-vendor: Add device specification
> 
>  conformance.tex                            | 12 ++++++++----
>  content.tex                                |  3 +++
>  device-types/vendor/description.tex        | 21 +++++++++++++++++++++
>  device-types/vendor/device-conformance.tex |  4 ++++
>  device-types/vendor/driver-conformance.tex |  7 +++++++
>  5 files changed, 43 insertions(+), 4 deletions(-)
>  create mode 100644 device-types/vendor/description.tex
>  create mode 100644 device-types/vendor/device-conformance.tex
>  create mode 100644 device-types/vendor/driver-conformance.tex
> 
> -- 
> 2.53.0
> 

