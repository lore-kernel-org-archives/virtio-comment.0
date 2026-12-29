Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563889;
	b=GTboaro1Olj92kQihuzkQ2fVt40TItWeL6d68NYebZnkTwkKMvm89HPPZ6CMaZhStAh8
	 dRnHSrIBLVSUMjX5XWPqkKuHynfWIRHwgDcYGao8YGCWkJMR9oI7IK2dpJocakHOhx6fi
	 6Upg/eHy1SUX1Y64NKF23aR1wuuqri30GLTfSa1+Wez56PhUTV9NRI7LLWl3PBet4mRxQ
	 FDE/H0Q4JB3oYfYdbV2A62l3EO54JSW+rCXlfCfpoZ5zRLON3xD0jPPweOIKKfxPkdFdQ
	 3fuQP+t/zzM9PcQjs2HGjrjFMIY6JNkWCenRInTgoeIFosclXixoBrpnBr/o9AKeWtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563889;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=u2m8dPVgPJuQe/K6+bt1iA8mVpHmk0XyXAu4p+wzbhs=;
	b=CvaXUlL3qhWBYDGhchxaAQB2n7np7awJw0FM8vReLRjsHeOKOxhOrtbT35TJtsM5LEdh
	 wmIz6d1c63J+stN0ARWILFU5CNpAwtn3ZFobi1ZUSIiNMxxjZdsfOwqHVs6VvYubkpVpj
	 BiiQ7SLzfZBCNjLrUDg+2RdHlzYCIqHQPJPGUlaf7YavvdaY6A04FdqX21shf8MP5qFSv
	 u5m4qxbNu9ibRd5UdcxjHl8f/0Ic7YCSGO7OHYUMlZvQnRgCqQMHdLJEPnlAK1VSxFxVR
	 VtQc1K7/q2P0YJ5aKJ2wmYgEV8AHJTxpegPxpeZZerd/PZSXAhrQi8NXmsXqh84/NRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A338Lcb9;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44F6606A31F
	for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 17:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B44F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A338Lcb9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798563886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u2m8dPVgPJuQe/K6+bt1iA8mVpHmk0XyXAu4p+wzbhs=;
	b=A338Lcb9UDOIawPJWi9l99EmDyfukKPOTGX0yMsAAK+yHDDstc705hPcN9XBZJ6R7uUa/X
	yL262XZcwS1J/VcyrfJlVpJTkaGeGUxfbuHutKF8Gg1abMe5DVDN1rnuv+3kjWape6WPE+
	eb4qLp/4SPO62D93A1VFc4x8abjifmU=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-632-AFfTLJARNL2_Hxxi_1-tDA-1; Tue, 29 Dec 2026 17:04:43 +0000
X-MC-Unique: AFfTLJARNL2_Hxxi_1-tDA-1
X-Mimecast-MFC-AGG-ID: AFfTLJARNL2_Hxxi_1-tDA_1798563878
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so85928395e9.3
        for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 09:04:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563878; x=1799168678;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u2m8dPVgPJuQe/K6+bt1iA8mVpHmk0XyXAu4p+wzbhs=;
        b=E82mSxyZI7myzgwGaptIbO61Tt5FFNLqtGZ6rj9dFAkOSxBxoGZ1E3iGIWc1lmCppo
         cVLt7hwSUq1903KJk8xbRR5Y8nz55/pAIbSTxz3o9A96EiSN40tfSydo6p69azAjbRvg
         F1gujpmEamSY43CbTa8GFej4o7pas9mGpBXZT1vqzriOrXbPVmXUg1D52+5+Zwa7v0z6
         DaQx6eW+FV4+jZPk3vT7shSgh18KcA8p5qATtdLtCfU9pKNJ6edyyBzKNnS5kveucKDn
         YndPSY2YP2aoR1NDRPZeX0YBAkPhzXTwZrPOXuZrlUURG3n83sQDFME1x47DVHTmDrpy
         qGVA==
X-Gm-Message-State: AB4q+uFNE4BfZV56c4aZ41qA129ed4NX83wbPCX3EG0ayv0eLrkXWzMV
	J5bpGM7UfuutOD5SvrnIhM6TX2NXA+k0G97glpnyxCuZ5BLgKQ9oEU1AzNt3ky+mqMif/lBG4uE
	PqPy2n5x1aPkLxMwYVgQ5BQVGP2MxYote3gQkET0cc5BCzbL0F4pNViymcZV1nyIGKRu45W4Zr/
	WNuNw=
X-Gm-Gg: AZFdTZcIISjLO1M3RafSUiS6CmJu88guMX8KA0CcZyBrL8LmU1x11ZykOSAuMPmXRVM
	0LvrANyGSmpgzEDVuWt9cslyOZDE6/i75rNdaPgZafHSEb6Lo9GSykffXD9gWDBb4GBNikiMNL8
	yN9627Fer/4WxDgL6WNHliWTFpBCpNcU2UwCTzENsp889oCW44jCIcrWCkmY8pNv4iQ28sQwhEq
	aIBUR+3UI8FArcRDhdot8232SdaMT5jkF0d+rxkhTXPU4iLhzM6t11RKn5Rer2p156ugbMh4/Pk
	J9eNnPySna4Aq7lTNJ+wQM4Oq75Q/N7AD8csu5bnknJmvhwrY2DB9182Xx3ebD0rqjoQ6O66dKh
	5LtvmvKcpYy7Jaqg65roMvvwVSMSkNO/f8uCyw9Jb7OxrNPeUnI8FYKUP
X-Received: by 2002:a05:600c:4e86:b0:4bc:316f:8cba with SMTP id 5b1f17b1804b1-4bdcf8cf3admr416338585e9.18.1798563878307;
        Tue, 29 Dec 2026 09:04:38 -0800 (PST)
X-Received: by 2002:a05:600c:4e86:b0:4bc:316f:8cba with SMTP id 5b1f17b1804b1-4bdcf8cf3admr416338065e9.18.1798563877912;
        Tue, 29 Dec 2026 09:04:37 -0800 (PST)
Received: from redhat.com ([37.168.149.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm814975575e9.0.2026.12.29.09.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:04:37 -0800 (PST)
Date: Tue, 29 Dec 2026 18:04:31 +0100
From: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
To: Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>
Cc: virtio-comment@lists.linux.dev,
	Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v4 09/12] virtio-html.cfg: implement workaround for
 htlatex regression
Message-ID: <azPoH1FLyA9xGbvL@redhat.com>
References: <20261126194632.2429425-1-alex.bennee@linaro.org>
 <20261126194632.2429425-10-alex.bennee@linaro.org>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261126194632.2429425-10-alex.bennee@linaro.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: QHeI5Ltju5lxnZMepz27WbEOUfDs8aZ62IQGBR_Wvag_1798563878
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Thu, Nov 26, 2026 at 07:46:29PM +0000, Alex Bennée wrote:
> A regression in htlatex broke the building of html in new Debian
> Trixie systems. The bug has been reported upstream:
> 
>   https://tug.org/pipermail/tex4ht/2025q4/003774.html
> 
> and the following change is a suggested workaround until the eventual
> fix is reaches the texlive (and by implication distro) repos:

Remove `is`.

> 
>   https://svn.gnu.org.ua/viewvc/tex4ht/trunk/lit/tex4ht-html4.tex?r1=1750&r2=1749&pathrev=1750
> 
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
> Tested-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
> ---
>  virtio-html.cfg | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/virtio-html.cfg b/virtio-html.cfg
> index c5b9a94..63bf9af 100644
> --- a/virtio-html.cfg
> +++ b/virtio-html.cfg
> @@ -1,4 +1,5 @@
> -\Preamble{html} 
> +\Preamble{html}
> +\expandafter\providecommand\csname hline:color\endcsname{000}

Would it be worth to add a comment that links to the bug?

>  \begin{document}
>  	\ConfigureMark{chapter}{\HCode{<hr><span class="titlemark">}\thechapter\HCode{</span>}}
>  	\ConfigureMark{paragraph}{\HCode{<span class="titlemark">}\theparagraph\HCode{</span>}}
> -- 
> 2.47.3
> 

Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
