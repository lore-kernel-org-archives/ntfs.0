Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796503319;
	b=PZOdnbxz21rD9+Y5OXX4QUYqrOEJAcENxZL13D/wpLsYes4yRWjLcZKBH0AEHn2duD9m
	 2u+ivDAgSe37LvadYk17woPvESEJP+d22r+/nLlrHd9hL3/3IqV4piCs2O5iilM+47hkb
	 46de16abgBhKOcXxbinU7e8AcneNtkmKsdNRuelogm2l4NfTrOE+xh62CY48r+HimwLGp
	 Gnsyk6mjYyuDz1mHmwThHbT5WjcZcKl/fk4kPYmcvEKL77Eu2kJ7aX8ocdyFqtMfY8eng
	 M34S6zxB3KUhAPrTzrDeGsHcMuV/DUEyA0avWOdy6IbLcwJ47DY5PagjnQV3gxePOaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
	b=S/n0Joc/1cnp2gK7M5Mjq/6qcYdsm1q73CBXNuLt1mkEU/UDtkSuR9sCi2VOOZ6xnpQP
	 fHrD14dpSWP+HYLrcYw0vDUIiTG2cvbpfdwFmtKIoynwHNi9uNEvd9oCi7fCpsu3BFLU9
	 QMhk+c1HPAGRdYBLvTyaH5MrtD4KOLiwtQvmc30V2qftQKCCuEm7Kvo/8AJymAPRvFtlk
	 5Ivu378/PFJY7vr9KNp7m7LcoDBpFpnWl5QzD0cQITL51y1LUQrwd5aZgQKTjkHwDjgVw
	 XDrkfXxsKFMyMQspXTiqSlMrlsTHWA/4Gey25Su+tHzaeHjz/a+uiNVih+5Ps9nLlGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=im7XMCbI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C9E606A336
	for <ntfs@lists.linux.dev>; Sat,  5 Dec 2026 20:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10C9E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=im7XMCbI
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2491364a12.3
        for <ntfs@lists.linux.dev>; Sat, 05 Dec 2026 12:41:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796503317; cv=none;
        d=google.com; s=arc-20260327;
        b=q+aaFfZ2HlgjhgU8yToaj+PYHRuDs5P33o+zSxCIJzbmBL98JYitVMf+8+YGOL1VSo
         gH/mI/l6VynYMh9IqGV94dtLiUGp50g/My4tqegzgF71Or8WslYw3awqFFMBTkLmj6Dl
         rNxeTb7d1/YrEHmOJqcZ6L2t9tp/n6xPCmksBIDtq3UObxi3rROjuFp7eJGNY0ix5Qnp
         sSbyOxZPnUSJhw6NlTMcyNTb7S3YJ1qTdA4p6+z7i6dGKCvH+vjeemzgVkvAoWwEL7Ki
         y+mYvHse+S15mW0+b71pP3QHLU+sTNsDpDTKM6hTtHyJr7vGiZcYYl/FtJ2h4CVlG8gX
         Siaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        fh=OBAvoGTmbCcJ527K9/dd7RmIDXoBeyDQUgxYOpSv704=;
        b=ckP29eTzzGzt4unBOSwOxyboOWDva/jYuxWV9r4L9KFmtyooNgdhiDuQB/RZjVtz/Z
         vLdJHg1veqM6FJCciHUtKKlPSv8JCktTV0kKwAc+poNmsvpoy0R/+i/ZGgZtA+0uZdu4
         yUd8bAHTHwaQu83fUdmv+apPNBDAFkNvT2WuyNhL/tURz33xLmcl8xHHrGyOFYg94GtG
         uEhWWYES21ycEbyvIkBf3seiyuF/Qf0yqfIihNmBqWfl+kMoJ43rgxy5OZQcKnZ72kp2
         xHJRgZBWh0w/Soy1HBvQyfQaaLDm5EpOnKzzyJxKM8LGWd/whVU+Xot2fpvTg/+0ZK3J
         2F/w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796503317; x=1797108117; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        b=im7XMCbI9wLnAz95J12pqSTCpteNs/2dPMVJ+nkhqw55u6s6miHt1KxTRHprGuqUY8
         1R5fSMheanIVOKQivyrAIlZyOsu3MZsgEnC6+XdbKrKtqIIhTZRbw/9JZggQUkylW3sd
         5FIIDiG2CqdADi6o7hQCuuwYcTXYdJArM3MLsc4EFpn+hgo0Q/rcNjyokl3VsPhJTPXh
         3NJp+ieHDjZQcjhvRR+LKnDHHsWvLIdXfNYe8QTcGtMxnNkxbTznqBVndN9TSJvjm784
         LninzfVRi93uODRRQECO3ja8kb/ZLYl/SwTv8y/uIe2r4y8JOCnQFSRR0uyaV0EqMEGk
         IMSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796503317; x=1797108117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        b=nQtBpKNfQFQpM+TyC6iASwR6Ft4G+j4P5/SUBq/1GY/PK5Kfz6Pu5LGs7fw4S+MmsO
         OZPFoUPSCGWD4zJxW0JJbrg+YTzzElyKxGTi/qvUGu2Mizc1Db8nAef2AKScQVFQPe9I
         83o25IKAlZFivAJg4G9RzEAk0PePDilBz+uelRUbkDDkpUhH60ZgEAmmO+cqMDKmBN9j
         OOIWQzPpZnANyHaIJ5xYLSMeOwR5qa3UndZlr3qaCMQ4QYOzlz2BUepEDA4hxzcFEXKd
         NNBXu3qW8d9uV8gqsXKB004Pv4bIzAG4bAPokdYD/76uRWYhrY4ZsHBMqkjEMWprXI83
         BIyA==
X-Forwarded-Encrypted: i=1; AL+hErGX4/yyWP2uyKUIKbXUsrORoaqtJvJUEJbYEst3ptfSchSSSfy9cOXAlibBlEKBozFdWj/4@lists.linux.dev
X-Gm-Message-State: AB4q+uFx6ST8m1ITz//uGlON2w6u2UmI5QYgTNK1vyQfFnxlzv4kbVV1
	xwmwxCF9HQGxFJXmcNncrBlNjrYgWvxZn9bBB4XtM65cd7Tud1oCpvy/47TMPU0CLyYexS5wGix
	qODGPi/rPCoOF3NPK8fsIkS7xPO/m5j8=
X-Gm-Gg: AZFdTZdXTZTJzZquiOMIGUvYNqNRp1V9CIlsKadZOX1tLmsbcv11nkE58iR83UUMWB8
	Pt80EdIynVqwYgz6B0mGVm6ncJOHS1XwVIa+v/Xu083K0oeK4IgJpGT7iKqRt32iTnyB2o4ojXX
	BsryToWx+PV1Cn5gahYsVYAcJDLGDEaZvPru3kbCPtVVz8o/q/+2/cme4NJ2x5xlxN2oG6Qest6
	n+4BFH+McMHQLxXtCJiA8mjl0z+l37peNwuHA0KFRZ5OM5JERyiTKBxX5iZGXfWYZJRINNmyrA0
	QsHIMBQRgZIHU06EmcgmIXJc9z9FAzbSECF7Ffxshc3G+kd4tGjYxeSVhEw6XNq6OENOtBtacsh
	ll0QRK3PVrqSVUsNAoXacOke1MaXSjzJpKcVJhhNGOpoQ0LnaM4oZ90++oHfoTtyTI0/AAA==
X-Received: by 2002:a05:6402:3716:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bcc0bf5b9cmr2918548a12.5.1796503317007; Sat, 05 Dec 2026
 12:41:57 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-10-koray.fra@gmail.com>
 <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:41:43 +0100
X-Gm-Features: Aa3M54oC0bp3nW6ovV_11FtQqC45XkPhVG6lASjgDgRWv8WqUnRdcWwObSa04q8
Message-ID: <CAOQ4uxh6acj7fs+Hjb_WqgUokLigjc8cveyE=NtFWgweBuB-wQ@mail.gmail.com>
Subject: Re: [PATCH v5 09/12] fs,ntfs: advertise COMPR/ENCRYPT xflags in file_getattr()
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

On Sat, Dec 5, 2026 at 9:21=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> > fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> > advertise them too, in preparation for upgrading ntfs to the masks
> > API ([1] and newer versions).
> >
> > Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> > filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> > following the FS_XFLAG_CASEFOLD example.
> >
> > Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> > FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> > FSX_COMMON, following the FS_XFLAG_VERITY example.
> >
> > Since during FS_IOC_FSSETXATTR and file_setattr() (without masks) the
> > VFS strips these new xflags (because they're both in FSX_RDONLY_MASK),
> > ntfs sees this as a change on already compressed or encrypted files and
> > rejects the operation. Fix this by checking for fa->flags_valid.
> >
> > Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.c=
om/ [1]
> > Reviewed-by: Amir Goldstein <amir73il@gmail.com>
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >
> > Amir, I kept your RVB since I just copy pasted your change, but tell me
> > if I should've dropped it.
>
> It's fine

Only the fs,ntfs: change it to fs: please

Thanks,
Amir.
