Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798560271;
	b=oCyJ9kc+GufUoB/0CADXLLV2et29a5u7rWRq1PVPGlNrJ5DrfIimr7DobbrKwcmEM2lf
	 4dkmZpdzvLv28WIFq/PfwUM9HYmi8nCFbLn56peAGQt9kFEIwyVGgqyXNFGZBO7TaLYXd
	 J+7cFZC1tYkoyswYY+XDrzTnGzSIB9dgvNLaUWoxl8IGMbMRah3QmWZPmgjPdv5ZF+l+y
	 0CmwtcpkQ9mZAI52uPdVdWKs21nradBeesktRcR5g029zyNfVWuOrr3hkZPoOJU7REt9o
	 Hfnd7FClkpoo+i6+F7jtm+qFBje4duvj5df2YUy5hATomIcAg7WAMbXYYjaS7GCYt9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798560271;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=jrSUUS3DL4UL69ZOeAIj0PLLARKFoF+xbH/GE0WlBH8=;
	b=bmtVuvBshv1XD27CwqdWC2nGKHN4eS5QZoWKzWYco1gepT741QNyNSJBbCQnkc9Ot6aQ
	 d8xr4tF61pG4chfBVk/y71zzQ0lCR7EO2c1p49v/gayeyqi9wsPpbPrf7HHi+BtLPRcy2
	 hCG752jIoFSuyhyInNNg1QmBQkL+NNkQPc/PSzphQX7e60m8qeyKe9RShX6sUR4jTcn8f
	 MKULOl0rx8DpXW+Y2zxRes+EAOLplFdKQY4JE3pMrTXh5XetpThbIJvn6PPPvP2GANrbO
	 N+2z1uvxY4CjEr39AujNlEEXQJfraZFzrWJCl2vPIi38JFFm6aZqjTwg6O3JYqXyHIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fhdd1s0+;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E57606A31F
	for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 16:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E57606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fhdd1s0+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798560270;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jrSUUS3DL4UL69ZOeAIj0PLLARKFoF+xbH/GE0WlBH8=;
	b=Fhdd1s0+JKTkP8cvjkRljztWDdtzu/VsjduCLGVObZQEC8OSVDi+coO467fvQ0WTjfXr3W
	Dy+aqTfWo1v1OSFRiU9nlnyuLYeZzDaSy0oWMQKScQGYGrL9sAjNbHEW/QFqNsQmXbLqtT
	oc9IMCsYuT9N+v254Hurtq8+T1BuIHs=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-561-M1DwcPrJNKmUf-YYL6xlOA-1; Tue, 29 Dec 2026 16:04:27 +0000
X-MC-Unique: M1DwcPrJNKmUf-YYL6xlOA-1
X-Mimecast-MFC-AGG-ID: M1DwcPrJNKmUf-YYL6xlOA_1798560267
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4e4c519bb9cso5213392f8f.3
        for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 08:04:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798560266; x=1799165066;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jrSUUS3DL4UL69ZOeAIj0PLLARKFoF+xbH/GE0WlBH8=;
        b=1dFC2qzMnbfGEO69LsL2G80N6OFgALnOD6KnVX1tS2mzzcLAe47XdqrzEKSdryzM2r
         qs4MjBODyyp7GX0JMw8jlMFs2vNNSDXsiD1zriK7V5Du1CDI8Qseiiw9sEkEY7qXiBn4
         ATs2F5xI9sI7Bu4rxI0kf+ZEK8SQYJE0hIEIlLu7h5VzrF25Q6v35zc692eKrP31zc74
         pIVIDQaXLG7I962Pt/ArOt/8eJvf7TNx4A++mxSxsSNEa/2+qzYD03owuV/xiJMY3Uqw
         Y4GnqjPxKNSmvLuVNpOM5sQbT0qlH3a6Z/dW6O9NuGnm6QVq6TBohvK8eG8txiijPag5
         poyg==
X-Gm-Message-State: AB4q+uH5g5uG9HnYnrZ5LIvGMmIZhOlKjmd498DAx0LY5cwYXbnYBveG
	ThX6hHWf7AZY0F2HwSVv5sULFgbGfqEIHydxuh92EcVOPnYGQHM0D2xmUG3fvXfda3dMk6SldET
	97PdgBFnCpSUyg3+gDcgbyIpmw3B4e4EztoJYI9VJVGYcc3WhWFzZ2hjfGWAS+BYWp0B/
X-Gm-Gg: AZFdTZex1I44AqosnkshRYLwbuVbO6VGV0pPXINe1xvD8YfPHMRgHB4F9yiCRG0aWFz
	a5CB2mTIlAMD+5n2eCC6Gp3TcjtYjdBQuOSLlgyOQUHysRtvSwPbUu8Kv/m7BW0O5MG6q9htTWG
	EXx/oC632Jt7T5Cy/GSCwTBj3R3dCpdx6q6fl9swotmM8De9t3AWNfQppvovR4jFoSq5kLI+urG
	01jHcye96IKOAsa0k2uxjO2AMuUF2g6tYg2fzV0dnZ4pNl49Eo3peeFITX+tqOxDFmgS7LjTwNk
	US11ElW6L6hEzdWqeN3Mt2YT0uWyw5C1vL8yDO1ebIu+nwKDxpmIssR47bOrNRZZBhs/4n7b1in
	23y6F7YmwtCfpie5aZ0OwDw4hUUDvRyyTqMM9qeRZAofrWiCcuoDVpxQX
X-Received: by 2002:a05:6000:2681:b0:4ef:dbab:1696 with SMTP id ffacd0b85a97d-4effe8c38c1mr37798006f8f.18.1798560266612;
        Tue, 29 Dec 2026 08:04:26 -0800 (PST)
X-Received: by 2002:a05:6000:2681:b0:4ef:dbab:1696 with SMTP id ffacd0b85a97d-4effe8c38c1mr37797968f8f.18.1798560266245;
        Tue, 29 Dec 2026 08:04:26 -0800 (PST)
Received: from redhat.com ([37.168.149.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm32374149f8f.14.2026.12.29.08.04.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:04:25 -0800 (PST)
Date: Tue, 29 Dec 2026 17:04:20 +0100
From: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
To: Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>
Cc: virtio-comment@lists.linux.dev, Parav Pandit <parav@nvidia.com>
Subject: Re: [PATCH v4 05/12] virtio-html.tex: sort package list
Message-ID: <azPaBAK--V9exBPH@redhat.com>
References: <20261126194632.2429425-1-alex.bennee@linaro.org>
 <20261126194632.2429425-6-alex.bennee@linaro.org>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261126194632.2429425-6-alex.bennee@linaro.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 0AoHMTpt3aC4JLPgtkqdFeFzBYs_8ICLvH_GTdQ7MLg_1798560267
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Thu, Nov 26, 2026 at 07:46:25PM +0000, Alex Bennée wrote:
> This will make auditing and adding new packages easier.
> 
> Reviewed-by: Parav Pandit <parav@nvidia.com>
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> ---

Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>

>  virtio-html.tex | 30 +++++++++++++++---------------
>  1 file changed, 15 insertions(+), 15 deletions(-)
> 
> diff --git a/virtio-html.tex b/virtio-html.tex
> index f746919..6107f49 100644
> --- a/virtio-html.tex
> +++ b/virtio-html.tex
> @@ -5,34 +5,34 @@
>  
>  \documentclass[10pt,titlepage]{report}
>  
> -\usepackage{parskip}
> -\usepackage{setspace}
> +\usepackage[T1]{fontenc}
>  \usepackage[english]{babel}
>  \usepackage{ae,aecompl} 
> -\usepackage[T1]{fontenc}
> -\usepackage{graphicx}
> +\usepackage{array}
> +\usepackage{chngcntr}
> +\usepackage{courier}
> +\usepackage{enumitem}
> +\usepackage{fancyhdr}
> +\usepackage{fancyvrb}
>  \usepackage{framed}
> +\usepackage{graphicx}
>  \usepackage{hyperref}
> +\usepackage{lastpage}
>  \usepackage{lineno} 
>  \usepackage{listings}
> -\usepackage{courier}
> -\usepackage{fancyvrb}
> -\usepackage{array}
>  \usepackage{longtable}
> +\usepackage{mdwlist}
>  \usepackage{multirow}
> +\usepackage{parskip}
>  \usepackage{rotating}
> -\usepackage{fancyhdr}
> -\usepackage{lastpage}
> -\usepackage{xcolor}
> +\usepackage{setspace}
> +\usepackage{tabularx}
>  \usepackage{titlesec}
> -\usepackage{mdwlist}
> +\usepackage{underscore}
>  \usepackage{url}
> +\usepackage{xcolor}
>  \usepackage{xifthen}
> -\usepackage{tabularx}
> -\usepackage{underscore}
>  \usepackage{xstring}
> -\usepackage{enumitem}
> -\usepackage{chngcntr}
>  \counterwithout{footnote}{chapter}
>  
>  \usepackage[utf8x]{inputenc}
> -- 
> 2.47.3
> 
> 
