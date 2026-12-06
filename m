Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796564965;
	b=PLZe7qv8nHeg/BjfKEX7wihafUSk8Uq2hwm2psEHBdFw8yXGyAp3AJOF13+4Jz7UX8rG
	 cP9753usV7g4T78hbemjB2P9LsIZho1m3a73sp6G1P8aKnzJGJdeQw+C1IRfWhHgESE5Q
	 A4MJPzMdsjKBzrSYvnJ2Pi4bmTa1LEk7BabZR+FUsbJNf4d0KN2W5ypLyIceL5f2s6oax
	 nE/BjKx3hvEZvvdUDxic0MJltY6EWasdaIybBajrpNfmDdliKI+5e9wqmEH3E+h/RO+zQ
	 7D8IQNqpegZiBc6jBSAa/ZY2IIenQNu9MXWbg93uCw6PZ/PebMizQMXjblgZk2fJMXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
	b=h7+NtdD22uab1J/zF1m9WbbQ6BBVx+5YHeiOc/4KIzU6MKSodzZII409ChkhKKKeIV7Z
	 +xCZi8k/Y9G+u/EHE5haBSm7NOGTtn1JjvoqfCVToMnGOo6yB9JutJ+rrFtCwMF9SVrwz
	 7nSLUZO9r4qI9qdnp487Ox9L1zBKL9oZsdRxv2bruPyqYrhjCXxRooOHI1Ru5BB3POiAt
	 alrpV7BbKXkoBH4sWJajca3MewAlPDKfhW1RFz3PIbLs9bDT7aT1XQb9u5SDZ7/Rvj4PG
	 NYycZb1UxH+ecQJlHrqv3IMEdnYLzio9ZiZ3DIt4jTGO45HVbKMnOb5oxM2uRUTngvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FTDhyrfb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0AC606A683
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 13:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C0AC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FTDhyrfb
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso3017283a12.1
        for <ntfs@lists.linux.dev>; Sun, 06 Dec 2026 05:49:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796564963; cv=none;
        d=google.com; s=arc-20260327;
        b=klnjzdGpPimqp+IH5JRewbcI3HpPBkE/AbPHVWSu77G4nS/doil976pmlCydga7c94
         30erPImzsKyt2fQyZkXr4sAlazuBjBtNqLJ+9wukWmfRw9d1pAu5kpNn3lVXA1xM6U4P
         viw2chE/Dznq11+vs1uQU90a2oVsnhVTIl4dRF09+Kld1ZwjhdG8F1Yz1fGFF1Wi3JQY
         BI9rkScnEeVhsP1IJRVvHzvl0jAy/x530X/5pPUpix1CsKvUUxlfxNXxgGS3vnRPSLj4
         NTM/kr/L5elakTFOraSRn0MaOY/5jUn3F7vBkCCyYtT/Wzk7KP4NFmUmibML2Rrpf3nq
         NJ1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        fh=LoEIu9L/wKijkYW9BnW4l2N160JEh/xL/yPvbQsVOpQ=;
        b=MaY1QoEutid4cBKbvum2XVjKqe9RMKnVjIKrbXJLnURjLlkId6VOxZQh1y9+6q0V2/
         y0JaJWo4k/JGIVfUVF7/oNRUpYSIJO8bcvZoLuFETAYI0DLKmr000aqKwSx8VRo1FeGp
         b8ljlBjGqFMDUtjRDILHo0ow59LOGYcFgvN9ZFw52tR+/CmOl5LoegoYBynKMloTB7sn
         e1q8fPF6fI3jL3GpX2eYxx6E9IiB9pXdKX8gj6zZajcbEZsGDOuSW3BY5eyimV4/YxzN
         EL7l2Uv71UBmCFqPLODGXev2qDVSKKB5+A0qYcanSpW5J197T+iGtNSkZlQEfraIIk6F
         2Ciw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796564963; x=1797169763; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        b=FTDhyrfbv6kAIc9bG4olicLfXHIL+8kwFoHLHtrRBHvmt2zqelqQQr85NQxLdgj6RQ
         2EX7dJV3YvshkilrEpTcRGkr7cxRjENHcFC+SbjUkoEOpS3dzZwzKLEbmyc5GBgHV1nD
         c0fVtrJqHYnoGJDvwRCD+RUYeuuvpM5VwUc2azPAsdMcfZ0lzKS/HwHRCCfm4JbAK85o
         7FrY0xtFPtEqyopJlSDo7BLbjBjtM4NerVWYhcB6gvh2FV+adMctqp/D6lHotISZ3J0T
         3LnVb4fboa0PH/7wbgnbauQIDgVd/r51lee2U5ot3swrYxX7eISYvIluxB/bFfhMhUe8
         Hs+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564963; x=1797169763;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        b=0haJDjOf34+r/6vV5m4l+TNz3/hT6zZc4zt7DLMtrsQiXW8ExwnJBlayc+BJ01U97r
         ptLzD/cjYc3/SlGctgvO+9tACzPqw9LgisvwhwWFcr2osoL+sprDOUm1PNSfx0G423UJ
         uqCGbWR2BqEIm3L/y3qLdbHmrKCjmw6FsIJ7fDtiOjcFMJYUVhkoUSag2dwX67RqKOMN
         wYDvlJywpXLfSF8UJtYzAGhfc77ZbR/5HYsKmU3r15Fv1QRJQ8z2zcH9ezMppGxXGjn8
         reY4Uho80+5Ohh566PAXFddItXkbFbhoUhuhl7pUArpogoWZFiNPpj2ZAo91Ex9V5mJF
         oPKg==
X-Forwarded-Encrypted: i=1; AL+hErGV392cNRcOdcIjBnmPr0GHIalEUctWT8Q/RVP/WOpxX54kweWhtv03uITyseSU6umZHAwU@lists.linux.dev
X-Gm-Message-State: AB4q+uHEq1r8EhxwTNFjGm4UkYBipE2bU5xatemaZSRBuPTJaYOMlRir
	gzGvvxIfbnxQQqWDcldW2oVGt43XiQoSQxxKpK2I1mkcyBam1WfECTRQCVZbpAQ88ddBO7zIyZq
	U8blVmGd6LBmRjJWoOAdZBakr/dPBLsQ=
X-Gm-Gg: AZFdTZfyIqU3m5CWiRoNgNbl92xQZi+inMfQ0H7sbqdLHM68olX6sRvjtdNxLy9Xzzu
	IwkftytIP9PCLxR1Hv052GWaHsfS9kAI/RJiiIEK4gsU46J92CKdMDo3J0zjbocLjX6rJ8NWn6/
	ICUbvzWT/x70NaMh0MUQ0gEbRXt+B7E9Kc9oxzheycZ9h/CIlTHZe/aqOAoVUdY3DL5XH3hIUsi
	db6bH6nvLBAVOgBmP3vXSdoldrAj5+qFmVUsfI2Em/8wr+xyped6ju1ikz1b+mex3JhOWkqEY2K
	LZGxOGxbxg/WTDAxLqRiEi8wxwJtesL04GBhlVXfIrH1X1aCEAGiWyTX0mqPft+m4cqaVzmcSgo
	lLcxoqIWyaZc5GvcTNlr8RbRa+P7HIvY+5JKbz2rr44fpc3INhleveFowekd+pxyDVbm6/w==
X-Received: by 2002:a05:6402:909:b0:6ba:8541:e530 with SMTP id
 4fb4d7f45d1cf-6bcc213d29cmr4018351a12.45.1796564962476; Sun, 06 Dec 2026
 05:49:22 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-4-koray.fra@gmail.com>
 <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com> <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
In-Reply-To: <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 14:49:11 +0100
X-Gm-Features: Aa3M54qMlH8pqH6-oHOCiKCbgX1uavBt0p1aeDPUmP8tja-Onm1r8TVzZiFHLJo
Message-ID: <CAOQ4uxhjiQxtWAbUUs5M+rJRiucczPaZAn-8j5V8AhhCbw97ag@mail.gmail.com>
Subject: Re: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor
 out set_preserve()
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

On Sun, Dec 6, 2026 at 12:39=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sat Dec 5, 2026 at 11:15 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> Move FILE_ATTR_SIZE_* constants from the user-facing
> >> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
> >>
> >> Move old flags preservation from vfs_fileattr_set() to a dedicated
> >> helper in preparation for the addition of masks to the fileattr API.
> >
> > This is a combination of two very random unrelated things so no.
> Fair.
> > Please move the move of flags to the definition of VER1 unless
> > you have a good reason otherwise.
> Yeah, I did it like this because the robot suggested it and I thought it
> was a fine since it's a preparatory patch.
> (Moved the SIZE changes to the uapi patch now)
>
> >
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/file_attr.c           | 26 +++++++++++++++++---------
> >>  include/linux/fileattr.h |  4 ++++
> >>  include/uapi/linux/fs.h  |  3 ---
> >>  3 files changed, 21 insertions(+), 12 deletions(-)
> >>
> >> diff --git a/fs/file_attr.c b/fs/file_attr.c
> >> index cc1621d3b710..77e2f1bc22ad 100644
> >> --- a/fs/file_attr.c
> >> +++ b/fs/file_attr.c
> >> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kat=
tr *fa,
> >>         return 0;
> >>  }
> >>
> >> +static void fileattr_set_preserve(struct file_kattr *fa,
> >> +                                 const struct file_kattr *old_ma)
> >> +{
> >> +       if (fa->flags_valid) {
> >> +               /* FS_IOC_SETFLAGS */
> >> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> >> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> >> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> >> +               fa->fsx_projid =3D old_ma->fsx_projid;
> >> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> >> +       } else {
> >> +               /* FS_IOC_FSSETXATTR or file_setattr */
> >> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> >> +       }
> >> +}
> >> +
> >
> >
> > Excellent way to make the code more readable and break into
> Nice.
> > understandable pieces but this non trivial helpers needs a comment to
> > explain what it does, similar to the not trivial comment that you added
> > above FSX_COMMON.
> Ah yeah, makes sense.

And for just the factor out of preserve (with matching subject), feel
free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
