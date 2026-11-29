Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795987854;
	b=KKi8QXb3mhrxHGMNN9fgRDk9cbB7H5ZmmmclgtljXQhYCrL1qm7gJbln/OF0Ro2O8mjO
	 4OPjtH/zdxBLHXMEpl2firvW2UK2RB1Q0B1L705+wLs1ZtSFrgVgf3jWQNcde9pAoHCyI
	 ovyOrkIIOauzTBapaz+zVncTiZGLgBGb0V+Ofkb7cNigu12WFDjQ2XQUIXIVfb/PJoDgY
	 RUrAnpnkrEJUKc9JgvTlE57bf8c5o0CYG+tUe8pelne5LbJXmy/3qvFvV4uBnfFjUeYZE
	 U5VteY+n4YhvVJfKoGPQxQPYZ9uvyU3a805k4uXqP3TmxHWQtROkA8CYw0DNS2hxxuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
	b=vzx8iGyjknoBtX9c72jFKSUPim6LQslXaU7j01ffSWk4lH7n34SJXwc74qX7IrXoIzlT
	 8ewoEhhPO3+UtAInaTwJn7FP/OUFO+pEnRmu6/v10zKUOLwD7j8h2J9IY0qQvTWsLS9V+
	 cR7xBtceBaou1QqdMG+Hyom0Z1/oyodP+5ELMHkoWAxeeBtDqsoiXHPH/R9KaatO7g4UH
	 B0DX8TgHnkFjzkZir5x3qg82oXMGsb/LiWmXRlzErq3PvuLzsw1xXvuFdLLYKRXAnKlkf
	 9wu/XV+fP2u+gSZovC8VQNzJBTTvgfq2wwXOEDdlN6TT74cZ5xKAeySHmDZzlqxU/7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JrFhmv71;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C04E606A32E
	for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 21:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C04E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JrFhmv71
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so15279132a12.1
        for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 13:30:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795987853; cv=none;
        d=google.com; s=arc-20260327;
        b=j4ctAqFdge4cjVo3QopC3Mp8qPZkHLWVp5SqTCAaF+eBxly5y5qyGabTDCIVpxeWkT
         qjVjY221Lik/UyKlx0+h6qdLvq/mtcuBX9jUfxZeFt6WCTWLG4d5mj/BEJRfhJ1GI+9D
         5z49oc94rkGAA3GZH25+UV3ksb+K0x9On6bOjyxUQTC41mHUGWET+bDxrIzVibMGNVap
         OEr2RadFIfZvwT9R3YEBdyvNhPpaWK4r5F+xCdDCI5G3zSEwjbaX296BBSJW3lqYQ6b7
         IfQXiiaES0aHvyI5rCAJWkr69d2Pn/3cmOQmqO4gdJygNIuRKe9Ujtv93knsWgb7gemz
         XNrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        fh=b0kY1t8AbYXAMaiz9iV2RLEwPz/nx1QZMx0Cwi3ypdk=;
        b=rvHp1SDuWSBpWC/HFFz9wvRCWWHYqhYyze6b/0JT1ci5asvwr6b3ebLBXJdJEVW/Mr
         +HVzAmqreMfax+9oLn3OMKa/bKm9Hv47P2RzABvP+570FBPT7JBSoNljC4b8QJt1zX44
         kiYFLeHhvEac6mlDhR1aF21UEArkXz1J5QR7h6uiyTXhwoeAe5OPYpP+iVMCPY9GB+wX
         XY+q0YzfTDy7z05fnfsOU2etSo9GHWrTbWk8MVBIn8ELvrTEXbA0eRNppEDhH9dCEGqq
         xwER/KXi6k0kDHLCipsT6xEzdRetLtQHhwQCO5Aj12spFIpT9OqW24+dUzbj/MPdVd5o
         JA6Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987853; x=1796592653; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        b=JrFhmv71DHAkplErfrQUMo9jvKahS8xdAorNcBUC3mvhqYv0tS64f+Ui91ZUFdUlgO
         C6QC3KpsHVXm3Nefw+FafviaIHbIGWlBtFJ/6afIna316/u2TMvg1vC2PK99zgONn8Tg
         rtgN4xkRjW/2dgYu0fHY4hUJOWV7F+9xWsidbkFGlUwnlNc10OUHbnzUxmHuN2XE4hH/
         Vb4FHryCa81M5aoBWf3EKw4Q/Z6fD9ULrdPju8FQDwlqYgjBUUAxfCaHYNFAtwoKXgaf
         OOoMX/vM6R0+fLhIjPvnBCt8ctmhS+Zg77MlrJ0Q+GTD1636NOS1VE3lgz3my94StvOb
         7NIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987853; x=1796592653;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        b=lpgQZo5870G9AvRpCB50TDVzttXxLjRGlJ/B3WXvtPKoMrQz6qhA+euFfo9svBn6Jj
         mnu62/xPkNHmgIMiAP7y+q5mrOTFeLp+aRT+DfSrEN4gZvrJhyJ5EROIk2pYTuRCWmDP
         644GsCzYkhZYXT3b2DCHwLmRnmGbOCP2vBklFnDwb+NSKyp5gDYhK7BCJaYyUIM8SMcb
         EeMXL4RAP1F3Qsru0251NnxWsQXuTl2YTUoKI+oPIzgXxPS0HbJiJLEf4uPHtoRt3u0F
         6CxFTzciLGiuWt4WrUsjfuS6kAY9O7NF4fVuWb1LPoYD8sfWevKnIq44/8wrnIl70muN
         IedQ==
X-Forwarded-Encrypted: i=1; AL+hErFGDqeBZQ7x7NIORPnxeF0jmhvNYgj4DLulQUXeusXL0aKU5S31JFiZBuccyJ9X4VFX7eax@lists.linux.dev
X-Gm-Message-State: APuU4Z9/cnGywOX68OZHJq6P9xA0SMypp1Hz0XD6zvQLmGbU1RvrFj+Q
	oKy1lfLJOcCoKKFHfpMKAlD4VztTAE59i4f+2wJ1eVy+kwkPF7u/rFmHBmwfRmQv6owQ4I0NI8N
	gJ31IkjllMhJQSjq1241f6+P9JOofORM=
X-Gm-Gg: AZFdTZfizy+wAIe8Ggae5tgPPpN9MPgTNkYqkqeEg8IIh+4zQpdygivDPBppogXhF5R
	jRmCkGl+WQJknunBVy/8UeJMmkvs9NE7SqUhQiQPlTVs0r3K1raw1ru7Ivh3x5TldHBc9P2uAYU
	Y5BvfS0PJ97KACMJ2HaanTabSh0oFP8AXFBRGZlV0jy+j8o39zjlDW+i3oaQr0J/XrTcSrMZwr1
	InuDaGlzUUx6SpmkGvCTY8Fx/uARP/08HXjQauS9kyFAQEMvilM1nf4Yuc3qvzsD8akyD461+w5
	XrAqiHztshFolRkj8RfDhepWIKQBDUlpiS/0AI/8WNoN1myAgk8KPhybboFXqw6DYRzcTZ+x5js
	ivqWmMWaEIQ3ZrKmtVHX2baWg0OrRuYKMIzyZfT6ff+gf9MT+q8FexSVC3ugqR8jdXPoLSA==
X-Received: by 2002:a05:6402:1ec9:b0:6bb:d5a2:721 with SMTP id
 4fb4d7f45d1cf-6bbd5a20917mr1828612a12.5.1795987852496; Sun, 29 Nov 2026
 13:30:52 -0800 (PST)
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
 <CAOQ4uxhizfmELpBDVN2d8J_yABXTrvZEAAVPatixVj99cH_LMQ@mail.gmail.com> <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
In-Reply-To: <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 22:30:41 +0100
X-Gm-Features: Aa3M54rtRnrAm8FjaX0AtohOiw4mb6SyNC4NvlgBEcoj1E23NDOyvlu-womVzfc
Message-ID: <CAOQ4uxhZSebgF1NBBtPg4UXZeUNOeaN3ORzxyyzbx=BnX-sryA@mail.gmail.com>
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

On Sun, Nov 29, 2026 at 7:20=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sun Nov 29, 2026 at 11:11 AM CET, Amir Goldstein wrote:
> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >
> > "vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL"
> >
> > This is not the best description of this change.
> >
> > A better description would be
> >
> > "vfs: advertise COMPR/ENCRYPT xflags in file_getattr()"
> >
> > Which is exactly the behavior change that I asked you to spell out.
> > You spelled it out in the cover letter, but not here.
>
> Hmm ok yeah now I understand what you mean.
> I should make the commit more about "let userspace know we have these
> too" instead of just a "add missing flags".
>
> > The commit message should also mention FS_IOC_FSGETXATTR
> > but for brevity the subject above is enough.
>
> what about this?
>
> "vfs: fileattr: advertise COMPR/ENCRYPT xflags on get"
>
> and the masks patch could become:
>
> "vfs: fileattr: add xflags masks to internal and user API"
>

I see no reason to go there

"fs: advertise COMPR/ENCRYPT xflags in file_getattr()"

is better because it names the actual syscall name.

fs: is more standard practice than vfs: in this code base.

fs: add xflags masks to fileattr API

is just fine as a subject IMO.

> > The commit message should also mention FS_IOC_FSGETXATTR
> (And I'll add this to the description)
>
> >> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> >> _masks API upgrade for fs/ntfs ([1] and newer versions).
> >>
> >> Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
> >> FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-write
> >> for some filesystems and read-only for others, to avoid breaking
> >> existing filesystems.
> >
> > This sentence is very hard to understand, because it is missing some
> > important information.
> > The CASEFOLD flag (and now COMPR) is only read-write via the legacy
> > SETFLAGS ioctl and read-only via the xflag apis.
> > Also in your documentation patch, you list them as RO/RW which does not
> > fully convey this meaning.
> > Don't forget why you started this patch set - BTIME is also going to be=
 RO
> > on some fs and RW on others, but in a very different category than thos=
e two.
> >
> >>
> >> Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
> >> FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
> >> all filesystems.
> >
> > ... in all the uapi flavors.
>
> Hmm, yes, but I should mention both "uapi flavors" and "filesystems",
> since casefold can be toggled only with SETFLAGS, but not on all
> filesystems, while saying that ENCRYPT is read-only for all uapi
> flavours doesn't mean that no filesystems supports setting it (well, in
> this case that's true, but in general there could be a filesystem that
> decides to expose a FS-specific ioctl to enable/disable
> FS_XFLAG_ENCRYPT and that reports FS_XFLAG_ENCRYPT in fileattr_get).
>
> Anyway, I'll change the message to be more easily readable and mention
> these cases.
>

Just try to keep it minimal but also accurate.

The fact that ENCRYPT is settable via another API is very much
non interesting for this context, so just need to find a phrasing that
is not incorrect but also conveys the rules about when it is ok to
put a flag in the common mask.

Thanks,
Amir.
