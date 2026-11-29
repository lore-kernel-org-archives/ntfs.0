Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795947132;
	b=3AWxT5Ak3FMJR/CtOcAEdopHIMpo7HjGehDhaOCix8k8JwfzzHkWInu042pj86ygaR89
	 LyUmhsUxDQltXwtMxYce4FIyTBSiqP64cYq7guN2sQM/7Irj94T995mZsMLbxlhCvfEfV
	 mnYaNprtmF5E2MTyWNoDivAmwIHMz5D6bgV5CONyjc31WQs1hy1lRFEVv6yK2lAYIprka
	 ID+z4pEHwQ33dKxUHyU+kvrWXKd7K0gpqF2dOahWfQv0/Q5MxLE5K3jIncYC2j/x4PYwJ
	 SBNIDD+aMNkUSZGyvqC0vwhl365dh8lQZT8cr9SnnC3X485C2ick5Ryp2pA9+dBoyoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
	b=MIdW7EBGPLAVoWmerIfzlodzNxm581toptb9fyAe2LSKWPTbRqFR2+PYucW7JNju5YIR
	 tbXdQKS+w+UWGgPdMl58nzoOkUMCykEbtXAEsqoJr/KRtUYSndBIQNNE6C6nvIbKPmm7c
	 UQRIEkI4gRAovHmCidFmb/V7m9iTvIJ6X8lZToQ6P8NTSvHUJ878mg8LoIUwlDEGEkqX0
	 oMF9K9HUFH2dvYBQzuMtyyml6waDuxcWyGQjFx38UHSzXcyc07WEkoiKMYsM5xiiKGq/k
	 CauM84wVhtODaucLem9GNUCrz2m5tcPtzn94NsEI4MuZBW8slHsn9E4xuULzAd8gngw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9KksWyU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33959606A32A
	for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 10:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33959606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9KksWyU
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso13332139a12.3
        for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 02:12:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795947130; cv=none;
        d=google.com; s=arc-20260327;
        b=aI3kyJSyOYlfLVBfBoxtd2EEyQzYJfYjCPx+PbzaHeyIfgice0UILUPmOmkiYxCw4K
         NgT4CgGSImTWxpmnrf5F01T/P2o6D4DFdPJisKaHcB7kPjpzomr2pDNCgOCedkOBNmVg
         orhfwrdT98Kq3R9R1Om7Ig/jIJMCTrxajCONvopUBVX7AysKWK61iIwIYOHKb1P1uMlW
         GK5Nukrx+hUuTQerqqUKE9wI8u+zlj5/jWdrl98VvfUcN1iYIz6MEKJJAjTgzrajMmlF
         ZN3KF4mpamnS50N0Hi5Pp78eLRv4b3g9cGCe/kJ4KW4m6sdheul9iYCmfgWVXqZ6E4Bc
         +6sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
        fh=RdilU2upZddPqRBHqKVE4fhtrzIhL7SFtKhnAGCD//A=;
        b=P/lsQEW6r+ZIZdnq0842SJ+02M631YncY01YK3kq0PFL6PxhaGRetQki/cUrFYkpC5
         2YrMLR1K4inWn/dTXrjk2NMj/DHKj7UW00uvd4buw1ekfCT1b3oNfTJ0sgeFu2mpQf4r
         J+mNGrtObafp61D3/8px8J9BGv41nO+9EIE7iRNcbjb9zJjh7sIyHoutwLlIvHbg5WLD
         7B9ayAHQNbNjgCjwAsqrjYTMiky4W2UB/KgAI+Lk7E2snrq8KTvMv4MURAVd3qTI1TMm
         +WKrL0rOF67bw1Yhh4zuIBigy5Q3efyr8ACHWVjk7CSs0KTYcHMUmhglM/UItTFEZMgm
         pAHw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795947130; x=1796551930; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
        b=X9KksWyUYkKiUFrTgXrhP+u4eDhZYWeexKBkEnHzpg8wptq5Spx8215Caj7jwLVoHd
         xxAqEcMWdqqRTuK9ue5tJ4fF3CGF+P6DkkCf5M6Bplo2H1sF88e4LZWb6cxgzASc9OOT
         FiLI/CBXknpV0FYq9r7c9z8HhwbxzW/P5rJriiFFZMKnSNqoszG8GJY24dJOpwVn2aij
         poDgXpGFL8gmdkqqUoOymkuDLV1ABg4zyf7naZs+VPqJZlVq/na2Iyk+tNSqayPphsXz
         lhVl3rzBAgRvxcG2LCtgyMjVO5tbXyRdYhCj36FqPZ9lSX1oYSiBcUM1+aafKyXOgA3x
         h/ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795947130; x=1796551930;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
        b=HcfOGcqdqKkvo96Ot/M0Al3yoBHIT6AOouYJwHxkj5pX+XjX2PX3htR38fNScX7gg5
         FDvdqDgW+XfDyMjEdZ+1lmktmu02iY0GdL/xeXwkauXx23998EHk6kNvpiAjGNmq9dcl
         qXQHfv6721wkt+gWqy1MzhoJF2GH+HcjCwTaK5TQNAQAq846vnX1G0djZPgasN2xP0Mi
         N5Pxhygw5D/g9ysPPexk7iqzWUL+xiDvpowfZmOeGar5DhGmanhTSpkG3vTeJzasrin+
         7Ula+7cMUZNFjjOzVYwumFD2V5wW9plDE5Iyjrfj0UO7IJro0ERj3LJhVdiYljYOrM5E
         Xi8w==
X-Forwarded-Encrypted: i=1; AL+hErGrTV9hG+lUX0muvrgktJI+U9Kgv3wnu7EsM+69Ybp/FT6PEj7U0s8ThToSDeSbZ4bDntyK@lists.linux.dev
X-Gm-Message-State: APuU4Z+kxlLaXdhPJBc8SESey9ed3pbKlq8xWZfcXRPXNpFV0O63QEK4
	av6QiZHuXVGqV3UtKravfBHKxsS/+nP7kCuW94M79hTmr9HK8kh0rBJOFtSF2aQseUEz5ubltL3
	cn8SaspKVHVTdeFpykho1xbB747C/5ow=
X-Gm-Gg: AZFdTZebKZI1pGzttZB1ni27yimY1xhI0efjzIhW8JHJWQFy/+GrnqrdAiORSfQabOe
	T/+QEMVNK1nvH3jmjE37ZOr/AHXQPDGtyPk0o8s28xs3UvDbeBvyPCB3Tt4mJfNVs4aGDbOPVI6
	vN4vTKSFCqpjFbxlEA6eZkNRPSrJrvgDKVkourMyNeXfBbxmGVyZEuBUpycO8hTCblXEtuhgOvf
	jvOtuRCLj/S6aljfvV/wNgfcY9l7sA5lwccfXUBImRMR8Bckk4zdnLprG03DiG5iZsVEGjAmIc9
	oRfwFB+Z/G5vybxXB1Am68r50W9rPZsNrYBwT/aF28IQMebhB7BhXUDsswoZRHKBmLLK0Gt1A9g
	LY5EPwIGjlk7582g8jHRIoz53uPbDb0ODGNrfcr/fprlvkeQOi19Ijt8YxlFmdoUUYDa2DBMclf
	voveaekkWklMo7KAdu
X-Received: by 2002:a05:6402:1e92:b0:6b5:87b1:ba05 with SMTP id
 4fb4d7f45d1cf-6ba37ed95c8mr20726566a12.39.1795947130192; Sun, 29 Nov 2026
 02:12:10 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-4-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-4-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 11:11:58 +0100
X-Gm-Features: Aa3M54pBYVC0O8SwhUgrGPIzNG-WkF9MnzZAINXdFdqCd93ragdZFmkN5O2wwNI
Message-ID: <CAOQ4uxhizfmELpBDVN2d8J_yABXTrvZEAAVPatixVj99cH_LMQ@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>

"vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL"

This is not the best description of this change.

A better description would be

"vfs: advertise COMPR/ENCRYPT xflags in file_getattr()"

Which is exactly the behavior change that I asked you to spell out.
You spelled it out in the cover letter, but not here.

The commit message should also mention FS_IOC_FSGETXATTR
but for brevity the subject above is enough.

> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
> FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-write
> for some filesystems and read-only for others, to avoid breaking
> existing filesystems.

This sentence is very hard to understand, because it is missing some
important information.
The CASEFOLD flag (and now COMPR) is only read-write via the legacy
SETFLAGS ioctl and read-only via the xflag apis.
Also in your documentation patch, you list them as RO/RW which does not
fully convey this meaning.
Don't forget why you started this patch set - BTIME is also going to be RO
on some fs and RW on others, but in a very different category than those tw=
o.

>
> Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
> FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
> all filesystems.

... in all the uapi flavors.

>
> Also update vfs fileattr_fill_* helpers to convert these two flags as
> well.

That's backwards. It's not the "Also" it's the main dish, as my comment
about the patch subject implies.
There is no "Also" in this patch - it does one thing.

Thanks,
Amir.

>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.11
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 8 ++++++++
>  include/linux/fileattr.h | 7 ++++---
>  include/uapi/linux/fs.h  | 2 ++
>  3 files changed, 14 insertions(+), 3 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 5d3834f4405b..314d779e41d6 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 x=
flags)
>                 fa->flags |=3D FS_VERITY_FL;
>         if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
>                 fa->flags |=3D FS_CASEFOLD_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_COMPR)
> +               fa->flags |=3D FS_COMPR_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
> +               fa->flags |=3D FS_ENCRYPT_FL;
>  }
>  EXPORT_SYMBOL(fileattr_fill_xflags);
>
> @@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>                 fa->fsx_xflags |=3D FS_XFLAG_VERITY;
>         if (fa->flags & FS_CASEFOLD_FL)
>                 fa->fsx_xflags |=3D FS_XFLAG_CASEFOLD;
> +       if (fa->flags & FS_COMPR_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_COMPR;
> +       if (fa->flags & FS_ENCRYPT_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_ENCRYPT;
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index fb158269b4ea..9a8de4190133 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -12,17 +12,18 @@
>  #define FS_COMMON_FL \
>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
> -        FS_PROJINHERIT_FL | FS_VERITY_FL)
> +        FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
>
>  #define FS_XFLAG_COMMON \
>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
> -        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
> +        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
>
>  /* Read-only inode flags */
>  #define FS_XFLAG_RDONLY_MASK \
>         (FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
> -        FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
> +        FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRYP=
T | \
> +        FS_XFLAG_COMPR)
>

The addition of FS_XFLAG_CASEFOLD in FS_XFLAG_RDONLY_MASK and not
in FS_XFLAG_COMMON left the code in a very fragile undocumented state which
took me personally a lot of time to figure out.

Let's please document the meaning of these macros better.
I propose something like:

/*
 * FS_COMMON_FL/FS_XFLAG_COMMON are preserved through RMW
 * cycle via either uapi flavor.
 * They may NOT include flags which are read-write via one api flavor and
 * read-only in another (e.g. CASEFOLD, COMPR).
 */
#define FS_XFLAG_COMMON \
...

/*
 * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
 * The respective flags may be read-write via the FS_IOC_SETFLAGS ioctl.
*/
#define FS_XFLAG_RDONLY_MASK \

Thanks,
Amir.
