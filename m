Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561261;
	b=P/0g+3a1qAgM8QPiSzv4ciDFJeh3eQvnY8/UpCdzBs6QHeWPA26gZXIoAMCX7rMPHuhb
	 gP0/tmFwAt+FohDd1QVg/SMQTHUeHTlpuF+l2kbE5leS8BBHgzv1rlKqtzvhEibX9UL0A
	 pInuZ2kNkWCtjJq90yjw8KufnaPICMjqGrfk2qIVWFHxC34oCN1qOAjW1bBEIWuinyKph
	 SdqoTYLG6DT1xGmem2A9GVR6yy8K8/J2GNo3EISwKzg0hGgvUgIlvJBjxdfzoIfqRNtO+
	 79UaqRRvXYDE7eX4O9bGMwbEaomq/7N64wvJVYvJqvh80arsemYa7+RBFokDYsJ6sng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561261;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=ke3HVmzpcixR5NuyeWM8RumtXqPpv4qNa6Zun7tMgBw=;
	b=dC2JDva62qS/LgoqC7kroZdc0sPjCnmIBxn6ghGkmtw7eXBLCb2oERJVZm3EKaxr9QIS
	 uRPU5iY695ovQDtBixZyQjUyUq3oRFhNJsFKsTGKejm7j2UuH/payM8PWy0CCIWIiyrdc
	 ssR4L7mT3pL8PUSu6AZ8mdBIgyoGoJODuVezALMsIABc2XXmscLxD2r+Wr2S/n3u0UvpC
	 UJRRjgTTiLLMOp7XMY+SPrug2cx/CqY0azZwOUeeRHpAXO/Wg5CIYwQ9vQe9Bw/JmxuqL
	 lC1HC2PLBw7qqiFJ7SJPa+6pUcnmlPVX5NrSBxQaVIVSdWRGKGp9yWpzwdbJx280Rfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DAisq6sY;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAF8606D643
	for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 16:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CAF8606D643
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DAisq6sY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798561259;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ke3HVmzpcixR5NuyeWM8RumtXqPpv4qNa6Zun7tMgBw=;
	b=DAisq6sY2cObgbmHDGYudXZm5qUmH07rYZUI+szWVeliaapFvcd60JKT/RnA89qj4XdbYl
	G17kiZPsW5PC0WFfrpSqE235BjVlB7AcRNJiy6sw78ZHq5gy9MMSng0xaI2Y3mr01CMBsX
	9TBWfABCLxIWPIlKU3bpbOR7MjTfp1o=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-686-cUXVpLqYOfS-JOAx0c5MSA-1; Tue, 29 Dec 2026 16:20:56 +0000
X-MC-Unique: cUXVpLqYOfS-JOAx0c5MSA-1
X-Mimecast-MFC-AGG-ID: cUXVpLqYOfS-JOAx0c5MSA_1798561255
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4f1420ef40dso2733464f8f.3
        for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 08:20:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561255; x=1799166055;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ke3HVmzpcixR5NuyeWM8RumtXqPpv4qNa6Zun7tMgBw=;
        b=Jppg6GSj3409HyqLv6lprX+1088fsv3ISEdWDNU169nCdqxFU6eYyh+S05D2zvEjuW
         7Tp7eWiOg/PWpi7EZ2DB94AODHcWWq6TxmpIw8vpzkyFmu/8byoh7fMQ2OE9XuC2JwO3
         vWPJM4RoEscm+JR6XY+AkZ74jBD75k16LS9n6eff/ReVCwUf5/NgCcxEzHFQeR4DlmGY
         f+IIG1c3DI2yEDB39chm9mBE5wayEqRPx7JzTFYtZlsZiQHa0xHVA/eXCF3r2twMOWfD
         x3pTjmnt4SoJ5iDVhgP6r2ZPSjgNyp4YtA5fMqych5JFsC26wPPqT9hez67hAp4QhJNj
         gF9Q==
X-Gm-Message-State: AB4q+uEPw1r7s5nK3JmT2ZZlI2mp5eVdvuYWSMjnRJNVSy3KjU51TooE
	YR4/QLP6SaIu0h0LojHuwVg5H3KJ3OFeSVzGUvIsxqid0qLq72k2jdTXUlg9PDF7+LyXWvBPOot
	o14ycRJ4G/CGnbYujgq9hZ0FZ89UqXPNJhVz+WzpA6Pl74dj55EAJ0inpbKlS1bmvILG7geoUcB
	Fx1qc=
X-Gm-Gg: AZFdTZfbX/2se+FjbNhTIAsk89O5/ryj/TYIuHOd51668zVYP8q1aCx8m/a29kKbeBd
	i9oMnknrpa6gyr4QKKVckLfrpLV09c6l/5spk06s7gH6cEhOHquHlZIVHuAXsVu3bdvG4LKUhFr
	32rh3VKslOFZeLiYxRCrI9q+4S8w97nhhdANOORLSmk+KaNvK0zk76jBiGGzdnq3HvrPurc2sCL
	xmraSEOTof6zplIBIXjqvVL7NmmESzK7n/m/KIWaXqlYm3dGmletHZNqFlMUkG/fpzc+hH6wRA2
	E/7D9pjvf7Po0mhfRq9RzseM0FcpmMs2qtkfjGZKiF1LYcYHEfOGqIVO4AjNndZvPuxmVxIoRND
	E1/w225TfZo30sokTh5u8N92Cw0ApMGcFSuCfJsJrA6iTcsdoYRNIQLeZ
X-Received: by 2002:a05:600c:8b17:b0:4bd:b6f7:7adb with SMTP id 5b1f17b1804b1-4bdcf8d9d75mr401562975e9.26.1798561255052;
        Tue, 29 Dec 2026 08:20:55 -0800 (PST)
X-Received: by 2002:a05:600c:8b17:b0:4bd:b6f7:7adb with SMTP id 5b1f17b1804b1-4bdcf8d9d75mr401562555e9.26.1798561254558;
        Tue, 29 Dec 2026 08:20:54 -0800 (PST)
Received: from redhat.com ([37.168.149.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm748962145e9.15.2026.12.29.08.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:54 -0800 (PST)
Date: Tue, 29 Dec 2026 17:20:47 +0100
From: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
To: Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>
Cc: virtio-comment@lists.linux.dev
Subject: Re: [PATCH v4 06/12] virtio.tex: sort package list
Message-ID: <azPd36f7OTISyJv6@redhat.com>
References: <20261126194632.2429425-1-alex.bennee@linaro.org>
 <20261126194632.2429425-7-alex.bennee@linaro.org>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261126194632.2429425-7-alex.bennee@linaro.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: heSfZ1ck35cWXzAEW_RHMJak96LIT-Te9_Vx7Rzpn-g_1798561255
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Thu, Nov 26, 2026 at 07:46:26PM +0000, Alex Bennée wrote:
> This will make auditing and adding new packages easier. Unlike its
> cousin for virtio-html.tex it is slight complicated by the additional

s/slight/slightly

> optional arguments for each packages.

s/packages/package

> 
> There is one package that breaks things so we keep it out of order and
> add commentary.
> 
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> 
> ---
> v4
>   - handle the fontspec special case
> ---

Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com> 

>  virtio.tex | 41 ++++++++++++++++++++++-------------------
>  1 file changed, 22 insertions(+), 19 deletions(-)
> 
> diff --git a/virtio.tex b/virtio.tex
> index e02b341..9071cb2 100644
> --- a/virtio.tex
> +++ b/virtio.tex
> @@ -6,40 +6,43 @@
>  
>  \documentclass[10pt,titlepage]{report}
>  
> -\usepackage[top=1in,left=1in,bottom=0.5in,right=1in,paperwidth=8.5in, paperheight=11in]{geometry}
> -\usepackage{parskip}
> -\usepackage{setspace}
> -\usepackage[english]{babel}
>  \usepackage{ae,aecompl} 
> +\usepackage{array}
> +\usepackage[english]{babel}
> +\usepackage{courier}
> +\usepackage{enumitem}
> +\usepackage{etoolbox}
> +\usepackage{fancyhdr}
> +\usepackage{fancyvrb}
> +\usepackage{float}
>  \usepackage[T1]{fontenc}
> -\usepackage[xetex]{graphicx}
> -\usepackage{placeins}
>  \usepackage{framed}
> +\usepackage[top=1in,left=1in,bottom=0.5in,right=1in,paperwidth=8.5in, paperheight=11in]{geometry}
> +\usepackage[xetex]{graphicx}
>  \usepackage[xetex]{hyperref}
> +\usepackage{lastpage}
>  \usepackage{lineno} 
>  \usepackage{listings}
> -\usepackage{courier}
> -\usepackage{fancyvrb}
> -\usepackage{array}
>  \usepackage{longtable}
> +\usepackage{ltablex}
> +\usepackage{mdwlist}
>  \usepackage{multirow}
> +\usepackage{parskip}
> +\usepackage{placeins}
>  \usepackage{rotating}
> -\usepackage{fancyhdr}
> -\usepackage{lastpage}
> -\usepackage{xcolor}
> +\usepackage{setspace}
> +\usepackage{tabularx}
>  \usepackage[explicit]{titlesec}
> -\usepackage{mdwlist}
> +\usepackage{underscore}
>  \usepackage{url}
> +\usepackage{xcolor}
>  \usepackage{xifthen}
> +% fontspec must be loaded after titlesec (which freezes ex-based heading
> +% spacing at load time) and before xltxtra (which loads fontspec without
> +% [no-math]).
>  \usepackage[no-math]{fontspec}
>  \usepackage{xltxtra}
> -\usepackage{etoolbox}
> -\usepackage{tabularx}
> -\usepackage{ltablex}
> -\usepackage{underscore}
>  \usepackage{xstring}
> -\usepackage{enumitem}
> -\usepackage{float}
>  \IfFileExists{ellipsis.sty}{\usepackage{ellipsis}}{
>  \message{!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!}
>  \message{LaTeX Warning: Missing ellipsis.sty: dots (...) will look ugly}
> -- 
> 2.47.3
> 
> 
