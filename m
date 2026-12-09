Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827420;
	b=zHjOwrbQ8scdeSGcVFXXEq1nIV3S8wWCdMhM27BAOjs4G8eamRITRbe3GkhpPw6f0MW6
	 c0pqfugFgcw0+VPO0E4uemFfMyjkUjNoWz2LQVrtKyxMB+MsLkNY9NPLwiBQ12MUDVUhi
	 24kfUZO+Zv6Yf+oTUrCkh8rw+ZX/WcWyGxOlUMch5F1mIsbguhB9zXSBIfmxGJM5Ip0te
	 M0dkTzAUyb1xjiupTADtLtTuFvnMO8hmZeoop1KHD4GvplqpvOUc2hIqgVWTRco4GKe9C
	 Su9jBDHrT07zBE/vbBRx53uw8ch6GRqL66CwHqVWL969WJwoSPo65vhOGpFGknqD1IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827420;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=DuNmXTxjyiupqO7vmurHjoOvEbP9SsBzXUBrz3mia6E=;
	b=rGqmzoDlNm4f2yLB108t0eNFGZ8GdbH/UexvFr0DLEpOgO3iwtoXGKLOGHeM9Q87HrPK
	 d9ZZvOXv7SFXMOKvXY2Z6Sl/U8metHDaqHfvk2vgY4PlCDeKFh83EqIfFTQaBeYF0UbCv
	 8yAziSq0N0bl0EzbKJpykSihvEWR5lesjAUGzCqgNEIDSsiBNQJz6xlRuDgVEKNxjnQv5
	 LY5M98Kkf5zDbprTthK7XQ98pd1dltsFp62hAzIqgB4HBIfip9xZYghkZfq8P1SYqy4a/
	 E3/hoYk1l3laRF4uacOpoBv3rbJl5M6JQfFcIUZ9qBv7ELq2YqBbq1jc1VssudwWI+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YVNTCc41;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35FE606A31D
	for <virtio-comment@lists.linux.dev>; Wed,  9 Dec 2026 14:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C35FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YVNTCc41
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796827418;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DuNmXTxjyiupqO7vmurHjoOvEbP9SsBzXUBrz3mia6E=;
	b=YVNTCc41TlH1Wogwm7zpmuD1OAqriqHx7g0+f6bFDOVtvu7TNV8zffLKsius4eq2D8EIdW
	EzO9PNN0bVVhrof96isDAmwREW98wUuAeI8CPPY8GXuhe8kGqqEIjqAkfZPj1OSiukCEHM
	EoraXaVEDv1uDLi5JjBdT475GS6tsxc=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-437-2Qt0T9s9O7qAcvHFv1Uieg-1; Wed, 9 Dec 2026 14:43:37 +0000
X-MC-Unique: 2Qt0T9s9O7qAcvHFv1Uieg-1
X-Mimecast-MFC-AGG-ID: 2Qt0T9s9O7qAcvHFv1Uieg_1796827416
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4903fc8537aso698899f8f.0
        for <virtio-comment@lists.linux.dev>; Wed, 09 Dec 2026 06:43:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827416; x=1797432216;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DuNmXTxjyiupqO7vmurHjoOvEbP9SsBzXUBrz3mia6E=;
        b=u4HVmNi9pwc3nzOiSYWYxbJ5a2j1UOEi0VwkY3rRgfV0rJiZvlVQvTRKEQKcZgtcos
         iJ/R7DYyuhwN2YgKhMQtibVIU4l+HgreGhvtgxU3fWZJudk3qnls/nCYKiUM4i58T9f0
         SxNNaSusw8IvuBnKq60ZbUp4rPPfgjLx7v1zytrhNdhA0Qq5xTu8aFz4sboq5DmLzsJl
         qzRmBzp8vLvbXxLy6IFUJg8Ll7jqNmNrOtdlFVBDEaTqBtA4YuTb1v2E4HKzllNHuIKn
         jpKEPuXtipTVU8yB5Thknc58DAgWlzusokLoiFGSB8uIPtVgyNdQuZCkkItEDvYGUj8S
         EI9Q==
X-Gm-Message-State: AB4q+uE3Kd0CgG3H7yszpabCYxIjX5RWZifGG6jj+23hrgmAIIVVHOV8
	r2mh9MQ0KiCFvjsMHn3EH61wZHYB6MgoCulPxJ/OsHqLW4x30cuCzvdexM7RMK8z3eCBTx+Isss
	Hbh4leMZwQDUyMs4ccbOiURVBVB/wvbVdK2MhZGGR809pHK/WIlnmumBHPot20ibAyklG
X-Gm-Gg: AZFdTZc1R4rIINSn37FzpzuT3k09ttRuZ0LRyxSVwLqGjN7hNTc7ej6G+WAa0MJ1FRU
	NNUyqMJW7X5pCE1whBph0E9JeTwiK/VtzBHJdjuk1D3xkNNQ7RUYkZh90fMSrGOxaOy/imor1Uo
	5bOCvyNDzflVVViTyWiRy+4YYk8h92BYiuzBv5CDY9vGFpgCjvIN/PL0Na5duLxXVywF/uK4Sia
	cWQvkMTXQDDJX0E4fkiuMA+EB+m6RG91IpYDsMhF/tMA80jxv027PPMO4NmUTQJra7rdywbnOgw
	K1/YF3ivDblWRbMLWEVfLpFWKvWx+qT3X0x690KuZnCRvvr4viGWhmp0BFZB3EY04a+x2KPlAV3
	LP+xTD2IrH3NNg/A69TI+x+WJPs908PsQXg02lUnu
X-Received: by 2002:a05:6000:200f:b0:4aa:2bf2:4d98 with SMTP id ffacd0b85a97d-4e045f4b285mr5531502f8f.29.1796827415708;
        Wed, 09 Dec 2026 06:43:35 -0800 (PST)
X-Received: by 2002:a05:6000:200f:b0:4aa:2bf2:4d98 with SMTP id ffacd0b85a97d-4e045f4b285mr5531454f8f.29.1796827415037;
        Wed, 09 Dec 2026 06:43:35 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0286718easm6892572f8f.29.2026.12.09.06.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:43:34 -0800 (PST)
Date: Wed, 9 Dec 2026 09:43:31 -0500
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
Message-ID: <20261209093917-mutt-send-email-mst@kernel.org>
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
X-Mimecast-MFC-PROC-ID: vgllq1fotcJjwHldFTkl4MIEd5qItrmI-E45pmi84d0_1796827416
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

The DRIVER bit.

> +
> +\drivernormative{\subsubsection}{Device Initialization}{Device Types / Vendor-Specific Device / Device Initialization}
> +
> +The driver MUST NOT set the FEATURES_OK status bit unless the driver has
> +identified the device, by platform-specific means, as a device which the
> +driver supports.

The DRIVER bit.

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
