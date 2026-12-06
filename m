Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559570;
	b=J4kVUAq3itpV3LC9OXM8g2LCBj2fZ5/KKw/ghIMFXV06omwzyUu2l+B5P6ezn6MXETf4
	 RlMV/OSB6vFAHl3dgXhSdOAjWRb5acdnHLl9F822ODZjkSeJ66NhUghWdKBG5lpoQcZg6
	 rSQM/Dn9v9uxLBdBHCpnhe/XqBYO5wJw8TSsxEnLQxB4SJ6SLEQmL/ORQA1uXzT/qGaCq
	 1BXEdfq4GufSAQNUAOHKOjEqZrP/qhxIOcPEIIcmS1i0vFg8RCIt6X+C/JG/j7njRWTJI
	 53ifzEUxyMstOzLDaLI+x2lZ3S3QkL0Vzaqeea+pNU5jHL3a9s8Bq2ysh4CQHDpGaOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
	b=Rqqp/9fpOGQR9hhyGN/BwZjMgEBkgrPgoimRpmcKM5SRCEmA40Riij/zZoiGn/1TKKCQ
	 Ex80OzEII9pZfUODbF4Ke2UICU4vH8fonfqEj6M06A7rdhB+XQzPXKECwUUEtSUPHJwOG
	 YnT3fWR2Jswj9FsT9a+kuYfnmussN3/CQDRYe9h2HOjSzSash6PDsJ5qPDuaGDjd1DkdJ
	 DXiLysjPn/Xd3Iir78hBfxd6kqI7iG3eAOe1xL8OaNI6yifyQF2b5UYVico5wFCrxNPlI
	 hr17iCQRRe4eSIAiksz0rCWNa38qAxktixdXtuKMbKxittLOsexzEPEXISdy2jAylNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Tbv/xGpn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41726606A333
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 12:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41726606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tbv/xGpn
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso2990765a12.3
        for <ntfs@lists.linux.dev>; Sun, 06 Dec 2026 04:19:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559568; cv=none;
        d=google.com; s=arc-20260327;
        b=KcCAVZIgNK4oz5tUgPKP823LuZjl2XXOUyutJaLQLfgymMe4CfIcH4/dtho1Fn4TwX
         V49qlApWoosLH1Y+vfNoHHE4Kx4AC3tNgPAxDdp3Zj+QRlSkQ68mloTzfEJcxW1C/lgI
         83QHj2GFbmwM+ITFn3slIbLWy4qkOUQMp/fDe/UhpuqaXzqUf2eWvL1LNyLfbK14mdxY
         yQ0prMMweH+3T/okGiT5JVsy4gxaIiaBtybkqe3KTH6Rdp7AYyDTlLoCH8bndYMJHSBV
         Ggj5qxrdz8t26ijpZNOK2tXYVzdY780IZL4j4gnVj2TYiGp9d4soQ6znQ5vZfPI/JD8K
         E52w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        fh=IJBLcYVbbqWvRQkaYjKw2IBEpBFumwpPHHJ/wQyLBL8=;
        b=QkWMl/MfEdYIWPZlcm0FI+IScI9/9krIIDGgPJKeFiCXppHK83BtWmwk3cZ714IAix
         xku07hhkVi/xkPXSSFHgahNAWES7ANaE4V3rA3XkG7AhqZn8MdWeQLMT5V5aKvwjWylg
         1jCBd1LmfcFLH/gz/CbjM6fio/RZKZkfcQlOiULmYie8o+zhIPNMBCHC9WmuBkouRs4e
         q6ZzVQszni1xEV1fKlPxEv0ISoBMcO5++k4vU88SiqAvLKsn6rp5IgaygPPhnNkZmqX/
         5NIXeAHCbEjvakcysuj5xScWImfSZ2NddtyxdMB26DgBX2loxKpcpyPNrMSW/XUk3und
         Av+A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559568; x=1797164368; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        b=Tbv/xGpnefphXPjJM5pFI46LjcoyQdOwqDAy9ICuUv4dBqc9s/0L41CIqL3Ogh3mE9
         6+kE6OQPQUo/Vfm4XtDaQuyo2zolHLEhWy4nPvLQFcTebM0Gf2CwkyFSEAUmyjUWJQpm
         1Av+OPsY6PNAnDLXFUKzhSImDkwCUhIy/SKkFmke1RuS2sJtRmmRSOOJpZBwiOOthc9V
         TiEXz1gr3Ig8i0a97ZDZ5+UgeDPHGwHcCNopAcEVQrEHcsZVdBBARgQ5C+eqgI1r2ycB
         0k7mHeDFWCcecQlyuNdJ31LFPc+943CKzETrtC9vOA+c/SJwKDSZIP4wAZFhVxcN9owS
         wH+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559568; x=1797164368;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        b=UlIqe/HfrOkEwz/gTBtUvhs1UFwWtgf99+HH/ey6vBX7UWFnawtl7MpUjSEAck8I4e
         nuHdwJsdIe84MiP/HfluHPqazO13liZKUt4CNYrQTq09IqGOKMmOHd6SHHuoh+bLxaAP
         tJOnfwbxFVXsJL107cl0rmhO5hHm6jp1mKAsalX4PiNjOwbfyZYxs6wVZN13kjacd88+
         SFV905fLMhCkj9njnu4C38MdKwU6L8T6mv56rKMKzGJl9siuEEK8BgFlrvCXMSQhCd+q
         WmF+BnL46NPB7WAzADycW/PAaUxVgiloWuX5C0fQw2dnu8kNIIHdlJkrKt1FBuD0AMo1
         AhSw==
X-Forwarded-Encrypted: i=1; AL+hErFWmnKSXjlS/ObmkClr6uXqiNOewDlcQRe7RA5DN1q1qfhieWfAhldJ4Z9n0J3AZRz986GZ@lists.linux.dev
X-Gm-Message-State: AB4q+uGNFhcpaVnQSQsRpKMQoUjPFKQviZxy28njQKt2sk5dYN/vcVf1
	OU3GkpK4NhLECxgQBFwzUbzXCnAwojsiWcpuoRlIVl1oPdtd85WH50rsEfMewYx/IYsVXhlQSpd
	h2iQ1l/v3u6yIAQ/SMHT741Z1NiU/RE8=
X-Gm-Gg: AZFdTZcylP51RXbXUD1+iDmABV/dAL6G8ZNbBcqA5I7BuC2uDGfTi4EqD8KuLVlW5qj
	ogXwpLbgEhU+00ABXh4I7rcJJicYm5UJlKdnlzIjdzvucKDH5IPleMrrIr71f1IUNKEEvWXZA9n
	m7w80+1HkrAlPdXd0wgBqUjRfRXKN060R6iIQe/v2STwJT4KUXmQfhUf/VklbeIpZTn9oDbJOgI
	Uv1LJDWL7JCbw0pueBvnpsbx18qAfTt1Q4WO3Z4kr1Z2WmfdYei01q5TsdQpBK52TapRQZC2btK
	vCQe0D8sOaodyjUaQjDc2DNjcr5hQkfnLylb2Lc/qH5TSPqZL2aZHzovU7zfaI0/iyw5lF0He8R
	isQYgT/lAwZadk3vaceWJzcPeNSKGsZw/IRMUoRMBS/4GpysEg8SbCsY4KbajDdm4ievR+z8=
X-Received: by 2002:a05:6402:1d52:b0:6bc:9242:fa82 with SMTP id
 4fb4d7f45d1cf-6bcc163db13mr3738075a12.34.1796559568332; Sun, 06 Dec 2026
 04:19:28 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-5-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 13:19:17 +0100
X-Gm-Features: Aa3M54qt4cDok51z--rXmiZUfWmxMeYRWty-a7l5nSyem--5QseD-PMRatuN0iI
Message-ID: <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com>
Subject: Re: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags and
 refactor projid check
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

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> In preparation for the addition of masks to the fileattr API, switch
> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
> xflags and refactor project ID value check to be cleaner.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c | 30 ++++++++++++++++++++----------
>  1 file changed, 20 insertions(+), 10 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 77e2f1bc22ad..c1a0272f1a83 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> +static u32 xflags_to_flags(u32 xflags)
> +{
> +       struct file_kattr tmp =3D {};
> +
> +       fileattr_fill_xflags(&tmp, xflags);
> +       return tmp.flags;
> +}
> +
>  /**
>   * vfs_fileattr_get - retrieve miscellaneous file attributes
>   * @dentry:    the object to retrieve from
> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *inode=
,
>                               const struct file_kattr *old_ma,
>                               struct file_kattr *fa)
>  {
> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXAT=
TR_MASK;
>         int err;
>
>         /*
>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
>          * the relevant capability.
>          */
> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL=
) &&
> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
>             !capable(CAP_LINUX_IMMUTABLE))
>                 return -EPERM;
>
> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags)=
;
> +       err =3D fscrypt_prepare_setflags(inode,
> +                                      xflags_to_flags(old_ma->fsx_xflags=
),
> +                                      xflags_to_flags(fa->fsx_xflags));

Why is this needed?
fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
VFS in all paths,
including the masks conversions,
and fscrypt only cares about a newly set CASEFOLD flag.
I think this hunk can be dropped and xflags_to_flags() can be introduced
in the patch that first needs it.

With that changes you may add

Reviewed-by: Amir Goldstein amir73il@gmail.com

Thanks,
Amir.
