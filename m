Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851842;
	b=e8LLxQQvV/RxKEXnBS0WKc2PqDBnudNwoVBX11rAVsOrvLdXuu4Bp6JHhAS+vhSJVakN
	 iTfFwVfn/jADxdRWmM+QBvdE9aA6TcYccSycpjX0JDoWDm68m5HWhBZT+n8/1p61pN+iA
	 udPMU5GZn7MvA7jrOOgYoSEQ58CcwNKi0n+g5wCyCsBnyFI5P2GB8amkckFT3vj8hGWS7
	 GFZjX9Nik9AOkj99hxZQrwZfICv/VJBFtgxNTOs3e3pV9UUYzH2QmLX3EBAKzy7S6/P4q
	 QIWRJI/NPojureCK9BsVQZL9TU2FUl6OYAYhe/wTIaTipb7sYrikIGZBPLltbXFvduA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851842;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=ugFZ7wZRCNAXCTnDg3TqCZzK1h04OZTgV9up6pQVnVM=;
	b=D7pEF/etTd0NzhYh/EOoblDI3TmeTZV9E20hQnLWWarU938ueR5175LhAPAA/r4Bbu7d
	 qhSJTuuLWN72fF2RnPAprXEdO6rovI/zempqG8h1I3ke/OeFV+L+iwAFddeckSKMUb2j/
	 DbRpgo7J1r4ca+SfmkeasxzhL9ERNB6PWHlyoNaKPFkzfDhyMFb1/zj0kXPMwz6m7z06V
	 Ce8mnCIjoaHVlyOyJSvSLaT/2tC/KF5RmHLRCVl/CZ7uRPvmcIkJZE797Mzc1pL9JTD5y
	 G5PeV8pu/wREz4NpMYpHt+tiTCVSXR/w0F6bOY2Q2JLmDbA8R7PiImXj9lTj5B5BiZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SReCIqKQ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB45606A31A
	for <virtio-comment@lists.linux.dev>; Wed,  9 Dec 2026 21:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SReCIqKQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796851840;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ugFZ7wZRCNAXCTnDg3TqCZzK1h04OZTgV9up6pQVnVM=;
	b=SReCIqKQKhQj3987B5N2sFg+7TqXucjpZbi18pqe5IAMNJzS7uubQq41aOdbu7S23HVAh5
	ql1RPEUXEN94Jw1WwdQvtImkS604YRyZdnIXgdd7h8VOAsuKr6SarGXEKIXM5Oy0WlfufA
	HIlinqZ3ycODnfQ1g0/Mx2GurSVkglE=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-656-tXZp5Wp3PFuHfD0Hff2UBw-1; Wed, 9 Dec 2026 21:30:38 +0000
X-MC-Unique: tXZp5Wp3PFuHfD0Hff2UBw-1
X-Mimecast-MFC-AGG-ID: tXZp5Wp3PFuHfD0Hff2UBw_1796851838
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a1f03f2e8aso5825e9.1
        for <virtio-comment@lists.linux.dev>; Wed, 09 Dec 2026 13:30:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851837; x=1797456637;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ugFZ7wZRCNAXCTnDg3TqCZzK1h04OZTgV9up6pQVnVM=;
        b=id8TIW2mrTbe2+leuFncOAUXz1tkvF0IqIaQ6VQS7VXOLl4bXpRYRZ4J1LGgZJ6SDN
         Y5eUSAxyGKhCgiJtV9vVFtIs/z+u9AmU10f3X/HNzK5t78CeWnpAhFSw1ZQtIlmulFtb
         DLS+BWoEut5Ve026f99cxaR8aWB/t2d60G33bbobODGV0Y98qLRXZgoLfNE3w8WmuUTE
         wya89mhUhZDUB/djiEk/ot+jkTRdHm04xiUJCIbzIVT3lAmXODCJrRrA2Uz0afemF8MZ
         JVm3J1Yku2+DGwbdeXQr1HzdBrU7tL1CTffRkYdXbgI4gd8b5wqOz+xOguE1LQ1Q2faN
         eI9Q==
X-Gm-Message-State: APuU4Z+/j6REZOXKlxS8HH1YU2EuwqWPylqgJ8JtYzsiYaXEcJURWTo4
	g4wPRqS8DhUzSHzYZcQhR2zyTXEJSjelXgNa72206j4s0hIuATlBLpyz5DPi0rB2v9wrLBvMSqH
	qn/JwkxwiObYf1P8UXPulWsYtd5D3Ddd2cT/VroN9vR7OAE8v9Jfl7jQvjTKjVYDL1nSR
X-Gm-Gg: AZFdTZfKWQAvN75ceaFQHXGXQCHSHCiSFAE1bDKmGMdbtIo+h6rXsQdTDK4LLi9ysmo
	uO+IjoCJp+6OVU9woqFHadbMOWM2PE749eDlJqeqFkWyn6Sh9rh6QAy3ROBnEp5OGyLfGU6xWJr
	M0NZsXBUZJVxt70bp1QT4cMa+W3htXhPf3C2/tSuFcCZXQdhKSkAk4p7zSSHX0qZWzbeihHQ4ir
	9wKlEVgFN1fKudqEP07v/RV4rrWGTplM11PwOKERj7yqdCNWMueDx5pxOCARO+nm5Rd3QCCPo9Q
	rxhug6p9gjbq9PXRv+9n8JHbflfuuMYk2BtIBv8jhZ80BZiQ8X7R/SxohvgFePiwagH5uxvSS2B
	wxlz/n4kiPq88sEs1vGXaoSoXYC0XaUANblKsu+Mo
X-Received: by 2002:a05:600c:524f:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bc0ed3522fmr79352375e9.17.1796851837421;
        Wed, 09 Dec 2026 13:30:37 -0800 (PST)
X-Received: by 2002:a05:600c:524f:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bc0ed3522fmr79351965e9.17.1796851836915;
        Wed, 09 Dec 2026 13:30:36 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a019dfdsm14627325e9.8.2026.12.09.13.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:30:36 -0800 (PST)
Date: Wed, 9 Dec 2026 16:30:33 -0500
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
Message-ID: <20261209162430-mutt-send-email-mst@kernel.org>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209104707.5845-3-peter.hilber@oss.qualcomm.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261209104707.5845-3-peter.hilber@oss.qualcomm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: NqBHLUmFnqnyin9cFfaiYujVRCbK-28BOVgtq6hMv_c_1796851838
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 11:47:07AM +0100, Peter Hilber wrote:
> The device ID alone does not identify the interface of a vendor-specific
> device. A driver which is selected based on the device ID alone could
> drive a device of another vendor, or another device of the same vendor.
> 
> Require that the driver identify a vendor-specific device by
> platform-specific means before setting FEATURES_OK. Leave driver
> binding to the platform. Leave the device-specific interface to the
> vendor.
> 
> Suggested-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
> Suggested-by: Michael S. Tsirkin <mst@redhat.com>
> Signed-off-by: Peter Hilber <peter.hilber@oss.qualcomm.com>
> ---
>  conformance.tex                            | 12 ++++++++----
>  content.tex                                |  1 +
>  device-types/vendor/description.tex        | 21 +++++++++++++++++++++
>  device-types/vendor/device-conformance.tex |  4 ++++
>  device-types/vendor/driver-conformance.tex |  7 +++++++
>  5 files changed, 41 insertions(+), 4 deletions(-)
>  create mode 100644 device-types/vendor/description.tex
>  create mode 100644 device-types/vendor/device-conformance.tex
>  create mode 100644 device-types/vendor/driver-conformance.tex
> 
> diff --git a/conformance.tex b/conformance.tex
> index 9af31e2c0ff6..8166d8cd072b 100644
> --- a/conformance.tex
> +++ b/conformance.tex
> @@ -37,8 +37,9 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
>  \ref{sec:Conformance / Driver Conformance / PMEM Driver Conformance},
>  \ref{sec:Conformance / Driver Conformance / CAN Driver Conformance},
>  \ref{sec:Conformance / Driver Conformance / SPI Controller Driver Conformance},
> -\ref{sec:Conformance / Driver Conformance / Media Driver Conformance} or
> -\ref{sec:Conformance / Driver Conformance / RTC Driver Conformance}.
> +\ref{sec:Conformance / Driver Conformance / Media Driver Conformance},
> +\ref{sec:Conformance / Driver Conformance / RTC Driver Conformance} or
> +\ref{sec:Conformance / Driver Conformance / Vendor-Specific Driver Conformance}.
>  
>      \item Clause \ref{sec:Conformance / Legacy Interface: Transitional Device and Transitional Driver Conformance}.
>    \end{itemize}
> @@ -68,8 +69,9 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
>  \ref{sec:Conformance / Device Conformance / PMEM Device Conformance},
>  \ref{sec:Conformance / Device Conformance / CAN Device Conformance},
>  \ref{sec:Conformance / Device Conformance / SPI Controller Device Conformance},
> -\ref{sec:Conformance / Device Conformance / Media Device Conformance} or
> -\ref{sec:Conformance / Device Conformance / RTC Device Conformance}.
> +\ref{sec:Conformance / Device Conformance / Media Device Conformance},
> +\ref{sec:Conformance / Device Conformance / RTC Device Conformance} or
> +\ref{sec:Conformance / Device Conformance / Vendor-Specific Device Conformance}.
>  
>      \item Clause \ref{sec:Conformance / Legacy Interface: Transitional Device and Transitional Driver Conformance}.
>    \end{itemize}
> @@ -170,6 +172,7 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
>  \input{device-types/spi/driver-conformance.tex}
>  \input{device-types/media/driver-conformance.tex}
>  \input{device-types/rtc/driver-conformance.tex}
> +\input{device-types/vendor/driver-conformance.tex}
>  
>  \conformance{\section}{Device Conformance}\label{sec:Conformance / Device Conformance}
>  
> @@ -264,6 +267,7 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
>  \input{device-types/spi/device-conformance.tex}
>  \input{device-types/media/device-conformance.tex}
>  \input{device-types/rtc/device-conformance.tex}
> +\input{device-types/vendor/device-conformance.tex}
>  
>  \conformance{\section}{Legacy Interface: Transitional Device and Transitional Driver Conformance}\label{sec:Conformance / Legacy Interface: Transitional Device and Transitional Driver Conformance}
>  A conformant implementation MUST be either transitional or
> diff --git a/content.tex b/content.tex
> index f962a6a2c4d2..c3bc3f9c5ef3 100644
> --- a/content.tex
> +++ b/content.tex
> @@ -839,6 +839,7 @@ \chapter{Device Types}\label{sec:Device Types}
>  \input{device-types/spi/description.tex}
>  \input{device-types/media/description.tex}
>  \input{device-types/rtc/description.tex}
> +\input{device-types/vendor/description.tex}
>  
>  \chapter{Reserved Feature Bits}\label{sec:Reserved Feature Bits}
>  
> diff --git a/device-types/vendor/description.tex b/device-types/vendor/description.tex
> new file mode 100644
> index 000000000000..9a37391ce58f
> --- /dev/null
> +++ b/device-types/vendor/description.tex
> @@ -0,0 +1,21 @@
> +\section{Vendor-Specific Device}\label{sec:Device Types / Vendor-Specific Device}
> +
> +The vendor-specific device ID is shared by devices whose device-specific
> +interface is not defined by this specification.

I am concerned about several conflicting uses of "vendor" we already
have in the spec:

- vendor specific pci capability - where "vendor" is virtio
- subsystem vendor id in transports - identifies the vendor but device is standard
- vendor id in a bunch of passthrough devices such as input

so adding another one is not that great.

Hmm. So maybe "unspecified/experimental" is a better name? Or even
just "experimental"?


> +
> +\subsection{Device ID}\label{sec:Device Types / Vendor-Specific Device / Device ID}
> +
> +52
> +
> +\subsection{Device Initialization}\label{sec:Device Types / Vendor-Specific Device / Device Initialization}
> +
> +The device ID alone does not identify the interface of a vendor-specific
> +device. Therefore, the device ID alone is not sufficient to select a
> +driver. Instead, the driver identifies the device by platform-specific
> +means before setting the FEATURES_OK status bit.
> +
> +\drivernormative{\subsubsection}{Device Initialization}{Device Types / Vendor-Specific Device / Device Initialization}
> +
> +The driver MUST NOT set the FEATURES_OK status bit unless the driver has
> +identified the device, by platform-specific means, as a device which the
> +driver supports.
> diff --git a/device-types/vendor/device-conformance.tex b/device-types/vendor/device-conformance.tex
> new file mode 100644
> index 000000000000..97fb61f078f8
> --- /dev/null
> +++ b/device-types/vendor/device-conformance.tex
> @@ -0,0 +1,4 @@
> +\conformance{\subsection}{Vendor-Specific Device Conformance}\label{sec:Conformance / Device Conformance / Vendor-Specific Device Conformance}
> +
> +No normative statements apply specifically to the vendor-specific
> +device.
> diff --git a/device-types/vendor/driver-conformance.tex b/device-types/vendor/driver-conformance.tex
> new file mode 100644
> index 000000000000..c376a504f015
> --- /dev/null
> +++ b/device-types/vendor/driver-conformance.tex
> @@ -0,0 +1,7 @@
> +\conformance{\subsection}{Vendor-Specific Driver Conformance}\label{sec:Conformance / Driver Conformance / Vendor-Specific Driver Conformance}
> +
> +A driver for the vendor-specific device MUST conform to the following normative statements:
> +
> +\begin{itemize}
> +\item \ref{drivernormative:Device Types / Vendor-Specific Device / Device Initialization}
> +\end{itemize}
> -- 
> 2.53.0
