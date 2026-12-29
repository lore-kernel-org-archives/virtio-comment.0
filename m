Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562577;
	b=aUKFBYhTw8wWj/XdXk/PjZ9ovluvdpLBxmb8A1g4A4CHPNarKriSRVAXehXC73M8Hx3Z
	 g+oOIUbtCQrNAbxAmCjN5uC3sq7m/CL+fF7E1yUtXO9g3vBIdTC0DFwFJ4oBz0ISeIBBy
	 8hLYpmUw++4C43zCGqjigZI+nsj0utJhvbcQlNJEoexCotntSJ+gBssp6I9t32no+fAQQ
	 tBf8kAa+QpBQ7pUgEtFsybXHAomOKCPRKTnh2f1Iw7SoGEpnQDDc0aF4ocbeKl1RbKo9w
	 gUsU4lYbP+fDB51hUaPmbulxrsMWuIR6r7IzBrvBYW/VKNpG7IvWZBMNxCng347pcqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562577;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=6nCF7FZZSuq4/pWINLlSkNGxQLEdnz2zbtw4b6sMMWQ=;
	b=B1qfoc7XWjZ1CiqLMGFGuXT3xRDP7Qpl1cGCJ7JW4/h5nm/yr1UBpHP8pBCWGsSgeyFA
	 BjVrVdEaQRDFh9RUnZRjmJ/JorYc5cV4Mzw6VWktn5b8S6wjKdxgTDdHnv9UemOETvgdc
	 iSjRwABgDnBYESbN32SAvg37zC55sCiFsoct002vMK6N1e2nZ4jl3nuRZQn1/iVMtIock
	 uPDUAfiCx3gLwqFzjIw60h4p8YXnK6vwNid9rw4BRw1S8c66U72pritvJImrBgqyJ6PkU
	 mhSJp/Yz9d9WRn4UELFx+QBnkk/gc1qKFRQh1GUEEneb7WQjgt4pDH2Apsz9nO3glOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ewkVqK3y;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D480606A335
	for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 16:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D480606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ewkVqK3y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798562575;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6nCF7FZZSuq4/pWINLlSkNGxQLEdnz2zbtw4b6sMMWQ=;
	b=ewkVqK3yjizLgdqks5r3ISBcN8u0XYWak1Bz0ctTOm2IxJDEi/4O8iDFw4MyJs7Z1Qr5lI
	DBoFf19ds550maVURw8B841gYjckfDhZRNkMrjPsKwgUNLGXtJ4fUhBuG8d3CGcwaiXEv+
	rM2sgOT4loFzWthHqaIKXrj74UrGH5M=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-258-9M8v6O6_P1uE1xRQjpch-w-1; Tue, 29 Dec 2026 16:42:53 +0000
X-MC-Unique: 9M8v6O6_P1uE1xRQjpch-w-1
X-Mimecast-MFC-AGG-ID: 9M8v6O6_P1uE1xRQjpch-w_1798562572
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a204f135ffso37023465e9.1
        for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 08:42:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562572; x=1799167372;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6nCF7FZZSuq4/pWINLlSkNGxQLEdnz2zbtw4b6sMMWQ=;
        b=CP+GR1xJkZEEnmOl29zkUlWTC+fjWbz8aOFDPQU6Jf860KJsAaQoXkKTJypSKmiUpO
         wb7Gftzg8OvULKLDxQnl8b6VOSwJZJodS3l2A5tVJYFxd6ItCvzcRcp9umEym6N7SQkY
         E2omWK8TgJQ4fzz2pD57jxIRf+6Z9N2jg3u47fC++wyq6gF7teochY6r+41fLi0+lKds
         hqG1+The8LvKiFt/aWTgJH/SkmO9ybmmVY5R2QpIR4hIuNUAavyZw1NwsF+5huWp4cGe
         ranwyAauwDkPrREmZ0p97zwmo8SQb8jie86uDNxo0oN4FrCQjZMBcectwsRnbWuVPbJZ
         Y9dA==
X-Gm-Message-State: AB4q+uGKc9kK4yCu1bbBuMCWBdBXfJ5J+fhZmvx0063ACqU523b37DF4
	M6bPgKcDM0kfAXCU9FaENpBWRncRUdiaXMZ8hkuRJ594yqAxRGu3Ao07ET0dMHQqJXWvsZ2heSW
	vBOlpsnJYNj/bkKrVnCuh5mwAqaX2brsg2et3qgUeitgafGCO9645CViJHu+B4bEKKs/xIb5j1w
	1Acq8=
X-Gm-Gg: AZFdTZdbXpbIxMQjBYVC3X+wiwl0kLoyczYIp3nhezIvcldNAaptZIyhaW6OR8pwHKj
	jtiMGNv/fyHm3BTLv8xOqkvRjrj6DR6ykvNfMYRnk8raxurBao5BBNahl+2m5OkSslYM3PCAfPb
	OVN4kSnWrjbipmC9BMmmy/00pOX9aHkR/F/N1EQUHr+Z+NRFlpkSl4A8wR+kl0r1HTmN7tABX+e
	hwcGDRAlOO/9qaTZmhKVmIItr23Ajl2fX7szDmEEpcGXDIp5aFKBk9XKNYNFqXsaJKn9Kq2D0ER
	atoyKyNNLNY1c1KNSz3zdLmrpEaoCGzMkQmM/42RyjtGvxzR09CfiaEyET8yEprk4RaS2X16Zub
	sBklqd6j/w+PGnfofy+bNinGjGmzlNtDC23SrfVNWw+Nw8TzbLe1GZ3nH
X-Received: by 2002:a05:600c:620b:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdcf8b0938mr377617625e9.22.1798562572337;
        Tue, 29 Dec 2026 08:42:52 -0800 (PST)
X-Received: by 2002:a05:600c:620b:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdcf8b0938mr377617315e9.22.1798562571905;
        Tue, 29 Dec 2026 08:42:51 -0800 (PST)
Received: from redhat.com ([37.168.149.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm802943955e9.5.2026.12.29.08.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:42:51 -0800 (PST)
Date: Tue, 29 Dec 2026 17:42:45 +0100
From: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
To: Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>
Cc: virtio-comment@lists.linux.dev
Subject: Re: [PATCH v4 08/12] title.tex: drop vspace hack
Message-ID: <azPjBVPeP8vTUzEo@redhat.com>
References: <20261126194632.2429425-1-alex.bennee@linaro.org>
 <20261126194632.2429425-9-alex.bennee@linaro.org>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261126194632.2429425-9-alex.bennee@linaro.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: EZsn0RigmlyE0c3fro7MpXSID3okUzDqIPYDN0lw2wU_1798562572
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Thu, Nov 26, 2026 at 07:46:28PM +0000, Alex Bennée wrote:
> This came with the original tex layout but runs the risk of causing
> the next section to clash into the end of the artefact section. Let
> tex worry about the layout without putting a thumb on the scales.
> 
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> ---

Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>

>  title.tex | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/title.tex b/title.tex
> index fec6906..547101d 100644
> --- a/title.tex
> +++ b/title.tex
> @@ -54,7 +54,6 @@
>  	\virtiourllistings
>  \end{itemize*}
>  \end{oasistitlesection}
> -\vspace{-0.2in}
>  
>  \begin{oasistitlesection}{Related work}
>  This specification replaces or supersedes:
> -- 
> 2.47.3
> 
> 
