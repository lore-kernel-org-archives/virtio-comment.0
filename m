Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561896;
	b=aJtBaiaV3R5rlwc1vOOR7P6JrMOX45h4zO71J3jbBvWkcF0+DAiH0SgW/BWuIBqikDYN
	 fN4STTQdDHcPWLWpxKaqOJ8I8ae1uhXPzQrUXxX59j9o9LM5JFMOJAmcdGrKJqISzLiuX
	 0kxlCqoRhA2csf9Q2PJyIp457X67SFx797sjeiQ1iKJirBHG/lMvCjJgE30kJBVjMPeo1
	 cbIbkeNVTNbrjxt5TulPTK3cXrL4PcaodqTkHh03Bp1ai7MU9I0P7ao30O3uBhiHzYRFf
	 VEkXoVqGQ4dN11Xb5Nwos6cn2pJ+NRvINYlQ2yu6APAGbd+dbwBcsFA8unH1vpkSTeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561896;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=j1z0UytobDWD5gcW8Nt080k5Ia7ghR+1u50dkt80d5g=;
	b=Gn3OlT12sDuHiJAriUgrd6HGY3dR1w7NaAbG3GD6jDIPZtLcmT6DlyOLxllOFzHly3Rf
	 EJvS2iQi3v8EX/HHXfURGOoi+sdCcIjZmZpB2gLvViuTEcTIloaUoET1Agl0V6ItO/MUn
	 Hu6bG5/14u3bCwRWoRijW6zrb0doXr9vRp9KjDSXDmrPr5lSVgxWNxlagMYBwXQDuuSSW
	 EvwX/B+0uw1CJZE2vZyO9fGhzAoRtfoMM0w2FGWCKf+/raLGyCYHDe+9ztRbdpZxcZXil
	 yDGt1cfd5WhqKd6G1XDqVBotL0ZSfke62bYSMojQglxBta7U0l5Uc2nME8ZtQdKychg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="i7rQ/1bJ";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5C9606A31F
	for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 16:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B5C9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=i7rQ/1bJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798561895;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=j1z0UytobDWD5gcW8Nt080k5Ia7ghR+1u50dkt80d5g=;
	b=i7rQ/1bJeIzPvjESgwTdAQdgVXkhqRK8PtozuU3sNweirQjISFCKllmvUpzT48khRhM0gU
	vLx7aWW1PyT7XBofl8MpDa3/XSxws1vEEAVZ/A8aQAX8kaHdamp7UVa3bjC7G5hmXZu6tj
	MYzfIgKsg/WiHllPs+7xnbz5FpZC/nM=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-83-G_oP9IkfPrCvvlb9kR3FwA-1; Tue, 29 Dec 2026 16:31:32 +0000
X-MC-Unique: G_oP9IkfPrCvvlb9kR3FwA-1
X-Mimecast-MFC-AGG-ID: G_oP9IkfPrCvvlb9kR3FwA_1798561892
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4f1378d7ad7so4165446f8f.2
        for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 08:31:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561891; x=1799166691;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j1z0UytobDWD5gcW8Nt080k5Ia7ghR+1u50dkt80d5g=;
        b=UMaH1gcyqwjmalLfcRFTIHdec8C+JLK+nT5AHtLNaFr8jm63HHuPAIou/v9Kw71rry
         RTptUMpUm80yDVvfozVkS8+SkwQXUiEzN1HK87yoDn/wwEsI+9k/CaMa7u3G3iLrL0H+
         cA2UxTkYFWjv7UmHEDBHO6KLoXD5j75hDICYaKburnQ0NKXg8kGbIrDiPGqzslNrWTe+
         e6ehjEF+J0MCPA826jl0djFP6RJqjgBGqp1/JdwKhuNgEzczSccz9/XDdUv8YXYwalvN
         byiQ+Nvv6T/cA/ZDranRZ46+RFuK/rstqE/wuPKUKbgd+JSBRfJGu8rUuiQltwC+PdVh
         ghTQ==
X-Gm-Message-State: AB4q+uGtoMgkqcVErVYq2CO02e4264lD1XoZwkp7ikX8rQjprCOBZeoX
	pkwimWbbbMVm1GgE5W55t4886MDjmCDa+/giD9Xnfc754v/IfynWLaATavwZE8IsTFDa2noN6rZ
	BM2ND22xO2FvSc4f+3V+976bUhfUf1znhF/swMEfkG1MqwNVOXQVrJ4t/VCTrY+iPezwkEnBmtE
	IxKlw=
X-Gm-Gg: AZFdTZemrzTaBPSVoFcb1WqUbs55XJEZeaXQUkGhYr6g1DcTVhSAGt3nCLsvRY6wFpv
	ErSr+Xii4M+CuQvPPuiLucH1PU96iO81kyQF1jjmxfXINjTgNoEJAaBDENS/3ouM21WXDFc/nB9
	vptWPJ5ltBX9C5OJYurXB454kJ2sglAiHuYqb0oOfdWngOrGgH0WlC/5Sa4kdcBasHmS1k7Zsoh
	dQSn+5DD5t+xO6a7noYwCffX17O890Ha8/caT1ypS9WInDI7Do24exDWUj/J6X4lgLWbHxqJpK7
	FbbSGLsDBV1I/rfsXeRKzn8DxG2gIRXaf3TA78r95DrorGeo9BJtVtYMsJCqFXW+Og+E4ee4WjC
	LR6GFqia5Q1qcWAzZEbZJKMV6WEo8JezmEQQEXZZmuMu3PQnDQK22Wd9n
X-Received: by 2002:a05:6000:1868:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4effe8ba48fmr38547500f8f.9.1798561891565;
        Tue, 29 Dec 2026 08:31:31 -0800 (PST)
X-Received: by 2002:a05:6000:1868:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4effe8ba48fmr38547451f8f.9.1798561891075;
        Tue, 29 Dec 2026 08:31:31 -0800 (PST)
Received: from redhat.com ([37.168.149.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm71318376f8f.20.2026.12.29.08.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:31:30 -0800 (PST)
Date: Tue, 29 Dec 2026 17:31:25 +0100
From: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
To: Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>
Cc: virtio-comment@lists.linux.dev,
	Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v4 07/12] specvars.tex: properly wrap arguments to \urldef
Message-ID: <azPgXVXQboUNZX8n@redhat.com>
References: <20261126194632.2429425-1-alex.bennee@linaro.org>
 <20261126194632.2429425-8-alex.bennee@linaro.org>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261126194632.2429425-8-alex.bennee@linaro.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: irHshpGWfYpcpR3BazU1BTa72Qh8FYMR_NBvjTmZO10_1798561892
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Thu, Nov 26, 2026 at 07:46:27PM +0000, Alex Bennée wrote:
> chktex reports:
> 
>   Warning 1 in specvars.tex line 6: Command terminated with space.
>   \urldef \virtiourllistings\url{\virtiourlbase/listings/}
>          ^
>   ...
> 
> While the space in this case is probably harmless we should be using
> non-ambiguous argument wrappers if don't want to drown linter output
> with noise.
> 
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
> 
> ---
> v2
>   - mention the linter
> ---

Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>

>  specvars.tex | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/specvars.tex b/specvars.tex
> index a80557a..cf67070 100644
> --- a/specvars.tex
> +++ b/specvars.tex
> @@ -3,13 +3,13 @@
>  \newcommand{\virtiospecfile}{virtio-v\virtiorev-\virtiodraftstage\virtioworkingdraft}
>  \newcommand{\virtiourlbase}{https://docs.oasis-open.org/virtio/virtio/v\virtiorev/\virtiodraftstage\virtioworkingdraft}
>  %Below must be used to make links work correctly in HTML
> -\urldef \virtiourllistings\url{\virtiourlbase/listings/}
> -\urldef \virtiourltex\url{\virtiourlbase/tex/}
> -\urldef \virtiourlpdf\url{\virtiourlbase/\virtiospecfile.pdf}
> -\urldef \virtiourlhtml\url{\virtiourlbase/\virtiospecfile.html}
> -\urldef \virtiourlh\url{\virtiourlbase/listings/virtio_queue.h}
> -\urldef \virtiourllatestpdf\url{https://docs.oasis-open.org/virtio/virtio/v\virtiorev/virtio-v\virtiorev.pdf}
> -\urldef \virtiourllatesthtml\url{https://docs.oasis-open.org/virtio/virtio/v\virtiorev/virtio-v\virtiorev.html}
> +\urldef{\virtiourllistings}\url{\virtiourlbase/listings/}
> +\urldef{\virtiourltex}\url{\virtiourlbase/tex/}
> +\urldef{\virtiourlpdf}\url{\virtiourlbase/\virtiospecfile.pdf}
> +\urldef{\virtiourlhtml}\url{\virtiourlbase/\virtiospecfile.html}
> +\urldef{\virtiourlh}\url{\virtiourlbase/listings/virtio_queue.h}
> +\urldef{\virtiourllatestpdf}\url{https://docs.oasis-open.org/virtio/virtio/v\virtiorev/virtio-v\virtiorev.pdf}
> +\urldef{\virtiourllatesthtml}\url{https://docs.oasis-open.org/virtio/virtio/v\virtiorev/virtio-v\virtiorev.html}
>  \newcommand{\virtioworkproduct}{Standards Track Work Product}
>  \newcommand{\virtiooasiscopyright}{Copyright © OASIS Open 2023. All Rights Reserved.}
>  
> -- 
> 2.47.3
> 
> 
