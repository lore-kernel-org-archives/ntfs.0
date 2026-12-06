Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796566145;
	b=tdHIRP5JScr6aabq10d298soeMFZ+gT51AdzgAifJ/HeSP9uOkEzzewQp7ZrYfaLlFBN
	 PkHz4iAmtkOFPYNoEvlY8kzKPdtNz+gJVDwOQgYznV+76OM6Pa85G4No4m8+1qovbf/rN
	 2mhvk/yssy72fQ6tzgZ1BtJMIzp/z5I18Bmrn21ppsLaIwV9ebsV/yBcOgqsw5VtvigR/
	 gmkNVmv9yzZ3NNV9vnoJ7aHxRRn5ZQQwdvumjHDQVqcTKRDydsGCNJSaI5KKnGRy3IB2J
	 6m+WBqKlJ0KkKgdSguPE9cq0jCXjPsb+N56JOQM6F/CfYckHaPu1wr+JDli3bsNcCbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
	b=xT9qFw7jtO166a5vYRdccO250c/F6pnKE7pwCirKqr5bFai4A6KNE85HA5NdeIdWaVeU
	 WlisARry17ff8vNlaj1BDGN2isQ9Syead5XgtyDYJokPAB6HVwKnV4n+WDp27+DjrjnFH
	 o8DW9lw/+K+rXJcZ7OHDnwK3NdEg+Np7Ek1jKW7CGHp/QJ4nD46IpGx3CT6b/Dn3wEIz9
	 r1E5m4TjiVn+KNgRGIocL9a4OWfGXWT0cPyVVSo/uTVEkNP2HIpDGMCcywijznarbNAGc
	 5+l1GjHszTHkiOz9J9zyR3UBquZrrM+6m4KfhQC7N75lYyHaU87uWlHz4GsfwfEkRKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cd5nup++;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0392F606A322
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 14:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0392F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cd5nup++
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so3017467a12.3
        for <ntfs@lists.linux.dev>; Sun, 06 Dec 2026 06:09:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796566143; cv=none;
        d=google.com; s=arc-20260327;
        b=d68+0woekwgFlVMSjlqpMT1oS8pUxcWLVyVu2O7/iIKw/2ghVQVcXuj70jgAu98OfS
         ivo3R8SmF3DE2pPM152BG0hAe83d79KwqgJ2kc7VLfjwcO2XgBFguoGPlupQmjRLYB75
         XukmVNx/EnUxR64MLlbI4LE9Q+opOcs8sId5ssA6/YXYGyRLfTu7Yrvd1OrILBmjP+gb
         65IqclpROfXtoaC/S+v3mlYtRACbOZtaqeJbJ0ydbe89OTaQ0lzfdRHuTjm4xQwjvNJX
         4PUz4upZX8yHsr+0OzT5RdOPX8aWo6uKdfc7BNSdDCLeWTStEkoE5la3UFi1jGPKEIkU
         mVCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
        fh=exyRhySFW655Y3HTjHRwlDKI4s2/iHuWH7rFBxk84Fo=;
        b=GnJgJCzBLH5pBjalUapaOdBKmAWFfIT3VnM5dPMl8d7Vi/1QidTkPsaZfok3hSP9YL
         0sKUQlSLdH9EufYFjmIriHepB/FSlP7RJeIEFj0zL0PuiKdXKq3wPkf4Sq/rK17FQRDk
         d16wcziTeFOH63pVxE2G6Wrv0QrjiL8kOaD7E1xARrkQEGNO3EOmYQAP9Crru7qsGZ1I
         OnYvVlcmUKI1TBCv+V14YfKLqtD0J68OejMejQXYh9y2Zsd6juimpchiIgVoAxRC16Ls
         YAMRPG4Lro2O67Z1OCFajgat27VFDWYjP6qxj/pOw+73v7cyhvKIL0mckhd2wCJ44+GB
         425Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566143; x=1797170943; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
        b=cd5nup++SlaSyTU1g2Nncis93jlUVnXuVwI56vCTMDIxbay+uBcV7xSuVomiFLm/EO
         0KC3wUdCwlQFq7rMEROezsKiSRvyRaGYIY9haOqeRsJGnx3GdscvGvzIriZdAydanXaT
         d48kbOpEuyoItHr2goBmvxolqdyAozPJc+o+StKoKCumPfLuz1WDiyi2/ArXx4DNZUN9
         btxiHlClN2svOLY2HB5kY1SY+akBQGFnqxwXeZTLojWjKtHv2djzK/P5ezcYEFUVgDmu
         sbJZ9rQqCxoUTKYC++XQ/DTBB4dT3TW6Tkmvg/WnW5MQPtQmZCcf0/8JoXbUwQ3kaoKB
         p5rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566143; x=1797170943;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
        b=UChHIlZPmi9WEuLB4ApTBh0ZNvVNFpxki7kPK6dfxEaA+jNjR3PAXwavaNOYq0kuX7
         gqxZczWRwygPXk88XtKHxHPHgvk+oeR6YCFM+GsvX7XqhiUKzjoOxrzZZ/xSqoLVGkF0
         ftn2hBeHp5jjM65duMyByCF8He4j6gMfTw+VcCOpo9MXrKiTzeTsJGr8rkhmwuNSj+lH
         SvWwttOU1awkeIt89gSjNH3Z074r0SEMMWj6dkhI9igC80VEHKl1YwVG3EjajmN8UPy6
         cQNRCWFDiixawK9YMtanzT9/mrupvqoeKasMGYB3ldNT0ZxYksuPReOGGSAwlsxBbqQQ
         y0pQ==
X-Forwarded-Encrypted: i=1; AL+hErElxkC0ikdoRyks1wbTIragzdlXrwdafz1QYod6TB81eJ+pKNiht+wb9d/0Uw92CLn9/n+u@lists.linux.dev
X-Gm-Message-State: AB4q+uE8toi0upjtlwBjgfpinKac9kRMGH9Amk7yIZLj0I7l05Ju3d6C
	Z6Rci/7YIXX6Qis9LAY+d2KXsrvraFeants5hHJ3A9AuE/EaESHsGXHzMM/fBxbASAIuJs6fNfF
	uynMsNnFnX4pA9DWouaOFzzxed5uNPE0=
X-Gm-Gg: AZFdTZfwqPNSCn8lo5bBVRVbIRQd45RmjyyNsysLEcO+Orxk8jNZjh09TdG663qgmkB
	gfVfzA62BXzXHj23dsELv9nGFsz+P8XHG7gfYJEXt/3qnHQPMpAsZVuKHafuJI0dfjZ2Yd4i0h0
	WjZ175+PLjzE3RsPv8keT3OlIgKvbE4NEH07UrtYZ87yOx2hpt8mKhs2rqFxQx8vHXhFMDDH2Pp
	PmUAaQS00JZdg9NKzSk0LFxDOIz6Atc9f4SLG1rbTTTHld6Wza5frmQtqqMU/FBIp68VB2xbHOK
	YJfx3zpe+6MaZFUumOCdWksL+OOK/0+yIM1xOWPBFkjLyPeGf55rqfpVddHt1HyHP4cOwjerxh3
	nSUv7FS0tRKiZaytbxp9L3bJnHFq2557hCDa6hMBusAh5oJRoUbK3Gje3XQ38I7Or0N4glA==
X-Received: by 2002:a05:6402:4441:b0:6bb:1354:220f with SMTP id
 4fb4d7f45d1cf-6bcc2252c8bmr4692805a12.36.1796566143330; Sun, 06 Dec 2026
 06:09:03 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-13-koray.fra@gmail.com>
 <CAOQ4uxjtk4co38fiRQY_7TQ2vJwUgGHA4xsrLtaoQ6Orr0+cgA@mail.gmail.com> <DND5GOIOHJU9.1BMA9RXXZL35F@gmail.com>
In-Reply-To: <DND5GOIOHJU9.1BMA9RXXZL35F@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:08:51 +0100
X-Gm-Features: Aa3M54ocJqBJ7cnj9FKqHQ_WaHMapGItpS40Cv5iO58BVwf4nq28l5kv256rrYY
Message-ID: <CAOQ4uxjYcggYvcAsWUFOTfu6dFXSPMgu3NS+ffCwK10x4s040A@mail.gmail.com>
Subject: Re: [PATCH v5 12/12] docs: add fileattr API documentation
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

On Sat, Dec 5, 2026 at 11:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sat Dec 5, 2026 at 10:14 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> Add documentation for the fileattr API.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  Documentation/filesystems/fileattr.rst | 465 ++++++++++++++++++++++++=
+
> >>  Documentation/filesystems/index.rst    |   1 +
> >>  Documentation/filesystems/vfs.rst      |  19 +-
> >>  3 files changed, 477 insertions(+), 8 deletions(-)
> >>  create mode 100644 Documentation/filesystems/fileattr.rst
> >>
> >> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/fi=
lesystems/fileattr.rst
> >> new file mode 100644
> >> index 000000000000..dc52edee0ecf
> >> --- /dev/null
> >> +++ b/Documentation/filesystems/fileattr.rst
> >> @@ -0,0 +1,465 @@
> >> +.. SPDX-License-Identifier: GPL-2.0
> >> +
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +Fileattr API
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +Overview
> >> +=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +The fileattr API provides a modern way to query and modify file attri=
butes and
> >> +it should be used instead of the older ``FS_IOC_[GS]ETFLAGS``
> >> +(:manpage:`fs_ioc_getflags(2const)` / :manpage:`fs_ioc_setflags(2cons=
t)`) and
> >> +``FS_IOC_FS[GS]ETXATTR`` (:manpage:`ioctl_xfs_fsgetxattr(2)` /
> >> +:manpage:`ioctl_xfs_fssetxattr(2)`) ioctls.
> >> +
> >> +The "file attributes" that this document refers to are an overlap of =
the ones
> >> +reported by :manpage:`statx(2)` in its ``stx_attributes`` field (e.g.=
 immutable
> >> +or append-only). Not to be confused with "Extended attributes", which=
 are
> >> +the ones managed by :manpage:`getxattr(2)` and :manpage:`setxattr(2)`=
.
> >> +
> >> +.. note::
> >> +    For usage by userspace, see :manpage:`file_getattr(2)`,
> >> +    :manpage:`file_setattr(2)` and :manpage:`file_attr(2type)`.
> >> +
> >> +Userspace API Summary
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +struct file_attr is versioned by size:
> >> +
> >> +- ``VER0``: The base structure, equivalent to struct fsxattr.
> >> +- ``VER1``: Adds the ``fa_xflags_rw_mask`` and ``fa_xflags_ro_mask`` =
fields,
> >> +  see :ref:`Masks <masks>` for more details.
> >> +
> >> +.. kernel-doc:: include/uapi/linux/fs.h
> >> +   :identifiers: file_attr
> >> +
> >> +.. _fileattr_flags:
> >> +
> >> +Flag Reference
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +This is the full list of currently implemented ``FS_XFLAG_*`` and ``F=
S_*_FL``
> >> +flags.
> >> +
> >> +.. note::
> >> +   Each ``FLAG`` name in the Flag column corresponds to a ``FS_XFLAG_=
FLAG``
> >> +   and/or ``FS_FLAG_FL`` macro in ``include/uapi/linux/fs.h``.
> >> +
> >> +   The ``Flag`` and ``XFlag`` columns show how each flag can be handl=
ed,
> >> +   respectively, through ``FS_IOC_[GS]ETFLAGS`` and
> >> +   ``FS_IOC_FS[GS]ETXATTR``/``file_[gs]etattr()``:
> >> +
> >> +   - ``RW``: Read-write.
> >> +   - ``RW/M``: Read-write only with :ref:`masks <masks>`.
> >> +   - ``RO``: Read-only.
> >> +   - ``-``: Not supported by that API.
> >> +
> >> +   Filesystem support may still vary.
> >> +
> >> ++-----------------------+-----------+------+-------------------------=
-------------------------+
> >> +| Flag                  | XFlag     | Flag | Description and Constrai=
nts                      |
> >
> > Flag |....| Flag |
> >
> > That's weird. Maybe | Attribute | ....
>
> Ah, yeah, definitely.
>
> > Also I wanted to say last time and forgot - might be good to add a Valu=
e column
> > where fsx_projid and friends are documented (?)
>
> Yeah, I agree, something like
>
>  | Attribute | XFlag    | Flag   | Value Field | Description  and Contrai=
nts |
>  | IMMUTABLE | FS_XFL.. | FS_I.. |             | .....
>  | PROJID    | FS_XFL.. | -      | fsx_projid  | ....
>
> so empty value (or maybe - as the other columns?) for no value field and
> the name of the field if it has one.
>
> Or would it be better just as X if it has a value field and empty (or -)
> of it has none?
>

- is good

> > Either way feel free to add
> >
> > Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>
> Thanks, btw I forgot to update the live html, now it's updated:
> https://koraynilay.neocities.org/vfs-masks/fileattr

Looks nice!

Thanks,
Amir.
