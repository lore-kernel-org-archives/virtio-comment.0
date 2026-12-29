Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572180;
	b=bmFa+LkI/THrMHkaKR7/tId+8m+pQVG0mtVXQ0ahsOveuDTyxbq/H2fjlis8XMdCfAbM
	 HvCYG1H4WmgJ1NaBznFQJBA/qM8UcVpDaXjjmFDKAvPSkX+kE3vhW+eWmPI9Lb8PdPCa5
	 9CrthxgiUwJgla16AQHi3C58jdABuUIdXM5fyOePtLjLC46hqpyorqSf6G3jAOEl5W2yY
	 mXWTcrdCG7GHZ5u967OMrE0e73GkH68Xuj9KynGAKDYr1PMzuSAhXl0bVY+Muxd1Z+Oyn
	 UV6d3WPciLgQBV6IdGAP3+5lODXwEclpi93SJmaMGMLHee+qhZii3aLtqgMzUW8Tkkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572180;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=uEXVs9e61x6o3VLdnnfD+ePaWQw9qbAKqNVAxeUs8SQ=;
	b=0wEQ1Qm/abJLOBR0qnEx9dx/eN5aAUd7Mg0vH4G7PfFd/OL/Jzpr/C68BvVxSowdO3sn
	 JNMA7G0ZDdlXp1HyWmW6gqLKHMR2nb2VJsxzRMdP6Mk47iBFNMXLBxQjcaFD8q6dLakRa
	 07s2J0qc5uCnT4selcLe4vFwzTMrdJTe2eHBlKYBIFPS2e0XKSz59HweTKKKeABXNe3Mb
	 EHaH+N1MWvLN1OW98+mJW5k7xL+VR76sqVtv1AyjBkQSGCro8Bpg/40Y1lFpaI33AOUFp
	 4d0Dqq+tb5pr9lVczBDdCxCzkHCDdjoGNtErWlEHT2sr6GEzLYUO7OzK0k17wLoorfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QsBHC5ZD;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D804606A31F
	for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 19:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D804606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QsBHC5ZD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798572179;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uEXVs9e61x6o3VLdnnfD+ePaWQw9qbAKqNVAxeUs8SQ=;
	b=QsBHC5ZDtU4zjD9AorK2D4cL8UbIirxcPdVES8ED2HuiJuzcR7AgHIrFPO/hF6Ecc+woJW
	d6yjtZeDLZ5+ePXDOqz9879KTgL7zKIon6iE3UmARUVvOaTXK73m5QdW03PqBbuqHFUI15
	nBXk3spJFar98Z1bu3pp1cTzAINoLwg=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-183-vjCTZNeTPQq9RuqGSDP1Dw-1; Tue, 29 Dec 2026 19:22:57 +0000
X-MC-Unique: vjCTZNeTPQq9RuqGSDP1Dw-1
X-Mimecast-MFC-AGG-ID: vjCTZNeTPQq9RuqGSDP1Dw_1798572176
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9248492aa75so112419436d6.2
        for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 11:22:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572176; x=1799176976;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uEXVs9e61x6o3VLdnnfD+ePaWQw9qbAKqNVAxeUs8SQ=;
        b=U0MFPjpV9Ndt9f2oVwjIJiYn9wNLHZR1dTmVjl5gAxlWZtzBoU2pD6M6FM/GeKqlNY
         SY3TRR8GEMvsjkFttpP2FVa62hI/y4ZJ2+nYMMmq0DLh0IkhuHxrLVCPWZJzvMCTtipP
         Puya9VNPEKAXLkaPuuxCBwPTl+qkygGqn+FHYw5USYrPSUNLk/tcMHHdadku6yjsAPdm
         913kiyQ7xs3Z0pteOiK+JM1OAUi0yt7y9fkfiCsK9Pu3KDTVfalovOCO00Mp6EoYB9SC
         SmVzR3+OvsElqed3MEkHIdvEmBt2XzEPKJRhgL0ygBS7yLx4DZR8E2UsBMdj/6nGYBVf
         VbjQ==
X-Gm-Message-State: AB4q+uFNrmlI3+fIvvCS2zvXGmHvI95/ev06ctcikfyEWnlSK1i5vCPg
	VMl2TH+5j5ejIbcbl+4bCvxUaw/lqA61TCIomlqOMbK4GuEs78FnMrSFNOeXQovvY0bJboRG6hB
	3kcc78nQ5ZKMiMmrsnRoxDxtaY5A+rRvA5WaUrzZl2+a+9EJI9JChSMLQVkkEKLC6pDO9
X-Gm-Gg: AZFdTZc8ndPeSJwxT1evr/ZPqierpWiwgYgQ8swAeiIFem6egy0icKNEFbXQHMRvnz2
	eavJl9Y9bk2h93w5xRVAevoEl4H6J4C5D/H17YXsa11wBmLVLpXAwE/1TxAr7Gn7aevzUsFZwN9
	Lz8SglV52nGMk2ZEcQYZOYghZ5OkiWU8P+GKOY+oAkhqgRQoPpLqghWeUQQlr3LOAJ3RTRPURHq
	Jz/wjnAKxPIj7+1XUeXnwwdtg9srlmN8RewQnLt3wekeHKHCuTIKc8vGVoQ/8B9iTExo/gEyRYw
	+BTx2YRbbatCk3LOrFxR4rN2qAkSb2gI7vchRjZt/u8TKmAtl0eXAKe0LCAC9efcMJid4lIOh1R
	ploZvIjYn1gAvdNf2DuXC170io+1EHXzeX2MN9dXk4Ve+WOPSLS9Vgnrc4b5BwSon5adkn8Bz7L
	V27HyfO459X1a0qQEdP0XW2mkGDUc=
X-Received: by 2002:a05:622b:303:b0:530:ea8c:1b6b with SMTP id d75a77b69052e-5608f3be225mr373340121cf.3.1798572176442;
        Tue, 29 Dec 2026 11:22:56 -0800 (PST)
X-Received: by 2002:a05:622b:303:b0:530:ea8c:1b6b with SMTP id d75a77b69052e-5608f3be225mr373339781cf.3.1798572175932;
        Tue, 29 Dec 2026 11:22:55 -0800 (PST)
Received: from redhat.com (pinamar-201-219-67-47.users.telpin.com.ar. [201.219.67.47])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92499e66774sm214558706d6.44.2026.12.29.11.22.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:22:55 -0800 (PST)
Date: Tue, 29 Dec 2026 20:22:50 +0100
From: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
To: Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>
Cc: virtio-comment@lists.linux.dev
Subject: Re: [PATCH v4 10/12] make-setup-generated: optionally add GIT
 metadata
Message-ID: <azQIiv1XSUYzwcqw@redhat.com>
References: <20261126194632.2429425-1-alex.bennee@linaro.org>
 <20261126194632.2429425-11-alex.bennee@linaro.org>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261126194632.2429425-11-alex.bennee@linaro.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: A1bNThVhSYT5ZEjcld1CKS-uZiyFr4njYdRpnGhnG4k_1798572176
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Thu, Nov 26, 2026 at 07:46:30PM +0000, Alex Bennée wrote:
> This isn't a full conversion to git based metadata but it allows for
> local builds to add git commit and tree status to the final built
> product. The normal formal build process is unaffected and uses
> manually updated VERSION, REVISION and REVISION-DATE metadata.
> 
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> 
> ---
> v3
>   - re-flow logic so we either do "unofficial draft" or the formal
>   OASIS doc type, not both
>   - use git describe --tags for more descriptive git point
>   - expose git version to VERSION
> v4
>   - fallback when git describe has no tags
>   - constrain tag search to version tags
>   - keep metadata in STAGENAME
> ---
>  make-setup-generated.sh | 101 ++++++++++++++++++++++++----------------
>  makeall.sh              |   4 +-
>  makehtml.sh             |   2 +-
>  makepdf.sh              |   2 +-
>  4 files changed, 66 insertions(+), 43 deletions(-)
> 
> diff --git a/make-setup-generated.sh b/make-setup-generated.sh
> index 2c5c7f8..932cef9 100755
> --- a/make-setup-generated.sh
> +++ b/make-setup-generated.sh
> @@ -1,49 +1,72 @@
>  #! /bin/sh
> +#
> +# Generate version and metadata preamble for the document
> +#
>  
>  DATESTR=${DATESTR:-`cat REVISION-DATE 2>/dev/null`}
> -if [ x"$DATESTR" = x ]; then
> -    ISODATE=`git show --format=format:'%cd' --date=iso | head -n 1`
> -    DATESTR=`date -d "$DATE" +'%d %B %Y'`
> -fi
> -
> -case "$1" in
> -    *-wd*)
> -	STAGE=wd
> -	STAGENAME="Working Draft"
> -	WORKINGDRAFT=`basename "$1" | sed 's/.*-wd//'`
> -	;;
> -    *-os*)
> -	STAGE=os
> -	STAGENAME="OASIS Standard"
> -	WORKINGDRAFT=""
> -	;;
> -    *-csd*)
> -	STAGE=csd
> -	WORKINGDRAFT=`basename "$1" | sed 's/.*-csd//'`
> -	STAGENAME="Committee Specification Draft $WORKINGDRAFT"
> -	;;
> -    *-csprd*)
> -	STAGE=csprd
> -	WORKINGDRAFT=`basename "$1" | sed 's/.*-csprd//'`
> -	STAGENAME="Committee Specification Draft $WORKINGDRAFT"
> -	STAGEEXTRATITLE=" / \newline Public Review Draft $WORKINGDRAFT"
> -	STAGEEXTRA=" / Public Review Draft $WORKINGDRAFT"
> -	;;
> -    *-cs*)
> -	STAGE=cs
> -	WORKINGDRAFT=`basename "$1" | sed 's/.*-cs//'`
> -	STAGENAME="Committee Specification $WORKINGDRAFT"
> -	;;
> -    *)
> -	echo Unknown doc type >&2
> -	exit 1
> -esac
>  
>  VERSION=`echo "$1"| sed -e 's/virtio-v//' -e 's/-.*//'`
>  
> -#Prepend OASIS unless already there
> +# If a second argument is passed we extract what we can from git
> +# metadata (closest version tag) and local tree status. This
> +# allows us to build an unofficial draft and tag it appropriately.
> +#
> +# The formal build process skips this.
> +if ! test -z "$2"; then

Nit: this checks the existance but not the content of the argument. 

> +    # base date on now
> +    DATESTR=$(date +'%d %B %Y')
> +    COMMIT=$(git describe --tags --match 'v[0-9]*' HEAD 2>/dev/null)
> +    # fallback if we have no version tags for reference
> +    if test -z "$COMMIT"; then
> +        COMMIT=$(git rev-parse --short HEAD)
> +    fi
> +    # Finally check if we have un-committed changes in the tree
> +    if ! git diff-index --quiet HEAD -- ; then
> +        COMMIT="$COMMIT (dirty)"
> +    fi
> +
> +    STAGE=draft
Nit: This would generate URLs with `draft` in the path, is it OK?

> +    STAGENAME="Unofficial Draft (git @ $COMMIT)"
> +    WORKINGDRAFT=
> +else

Nit: If DATESTR is not defined and REVISION-DATE does not exist, the date is
left empty.

> +    # These are all stages mandated by the OASIS process
> +    case "$1" in
> +        *-wd*)
> +	    STAGE=wd
> +	    STAGENAME="Working Draft"
> +	    WORKINGDRAFT=`basename "$1" | sed 's/.*-wd//'`
> +	    ;;
> +        *-os*)
> +	    STAGE=os
> +	    STAGENAME="OASIS Standard"
> +	    WORKINGDRAFT=""
> +	    ;;
> +        *-csd*)
> +	    STAGE=csd
> +	    WORKINGDRAFT=`basename "$1" | sed 's/.*-csd//'`
> +	    STAGENAME="Committee Specification Draft $WORKINGDRAFT"
> +	    ;;
> +        *-csprd*)
> +	    STAGE=csprd
> +	    WORKINGDRAFT=`basename "$1" | sed 's/.*-csprd//'`
> +	    STAGENAME="Committee Specification Draft $WORKINGDRAFT"
> +	    STAGEEXTRATITLE=" / \newline Public Review Draft $WORKINGDRAFT"
> +	    STAGEEXTRA=" / Public Review Draft $WORKINGDRAFT"
> +	    ;;
> +        *-cs*)
> +	    STAGE=cs
> +	    WORKINGDRAFT=`basename "$1" | sed 's/.*-cs//'`
> +	    STAGENAME="Committee Specification $WORKINGDRAFT"
> +	    ;;
> +        *)
> +	    echo Unknown doc type >&2
> +	    exit 1
> +    esac
> +fi
> +
> +#Prepend OASIS unless already there or unofficial
>  case "$STAGENAME" in
> -	OASIS*)
> +	OASIS*|Unofficial*)
>  		OASISSTAGENAME="$STAGENAME"
>  		;;
>  	*)
> diff --git a/makeall.sh b/makeall.sh
> index 37e6c34..5f5d5dc 100755
> --- a/makeall.sh
> +++ b/makeall.sh
> @@ -3,8 +3,8 @@
>  export SPECDOC=${SPECDOC:-`cat REVISION`}
>  export DATESTR=${DATESTR:-`cat REVISION-DATE`}
>  ./makezip.sh
> -./makehtml.sh
> -./makepdf.sh
> +./makehtml.sh $1
> +./makepdf.sh $1
>  zip $SPECDOC.zip $SPECDOC.pdf
>  echo Generated file $SPECDOC.zip
>  echo To change output file name, set SPECDOC environment variable
> diff --git a/makehtml.sh b/makehtml.sh
> index 45b7080..cf1a8d7 100755
> --- a/makehtml.sh
> +++ b/makehtml.sh
> @@ -1,7 +1,7 @@
>  #!/bin/sh
>  
>  SPECDOC=${SPECDOC:-`cat REVISION`}
> -./make-setup-generated.sh "$SPECDOC"
> +./make-setup-generated.sh "$SPECDOC" $1
>  
>  cp virtio-html.tex $SPECDOC.tex
>  
> diff --git a/makepdf.sh b/makepdf.sh
> index 9cae903..bdfb8e5 100755
> --- a/makepdf.sh
> +++ b/makepdf.sh
> @@ -1,7 +1,7 @@
>  #!/bin/sh
>  
>  SPECDOC=${SPECDOC:-`cat REVISION`}
> -./make-setup-generated.sh "$SPECDOC"
> +./make-setup-generated.sh "$SPECDOC" $1
>  
>  rm $SPECDOC.aux $SPECDOC.pdf $SPECDOC.out
>  xelatex --jobname $SPECDOC virtio.tex
> -- 
> 2.47.3
> 
> 

Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
