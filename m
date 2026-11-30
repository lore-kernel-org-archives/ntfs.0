Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052308;
	b=XeEFTNoYAN3L32e07TIcvxzuNd5QncvaQobzaFZav5FJ2plNBCX4iJhAtJbQORIbKhuI
	 3f1hgWdXiiep4sHbuIZD6u+EjZefQxBLf3tZwKiJeaBCxNHOoxJLje53QOkgMKbt5N+ud
	 T127uLr6PDZeo5jJ0HFoCYF9H4yXR1mgIQaxfspwCsJ6gLPtvRcHKi+wJMFCpj+9j2INL
	 0WEQE+2wqPVrfRqNo0m5cSRAma6eoI43c4R+goI4EyeZ/tvWsEhuzZ+YvuPhgpDoAxpnB
	 KoqoeLhc1cNGTgB4QMisAnORehPH+2neCgfExjgDQA/kJquaFKbj4hpgITONvZ31jTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
	b=hKBeYD2sG1Qx9tuut+loNvAt9hQ6xWHm9ECnLiYQU8U3D955gcdN7RHOrqV/ZbnnXQk0
	 1FL+/EbKeFgDXRR3ABirLPBWQ9ZE9NB6ElWbGcchPz3sd/1H9yHG7wVXhfFLJNusTsVjh
	 vc0EGH+DoTG20rUQGUNvasI8AeehlEGxMYMXRsNdvfSXAkYWbwVOAW8ZKdnEk7mSBzmC8
	 RLEnsweNOSxyyZ/jo4qsCsM1Nb/ebAXRnVRaNhfiYUS1OgE/LEecUU6oEVglZJNYEQuh/
	 C966BwaVwiRVHqy8g7zI2LtGe9SSQ/6l9qwAXpfUaP1dF/tBKHqVJ/zZd1druRtJWJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iUMqDH8A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E680F606A32A
	for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 15:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E680F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iUMqDH8A
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b88b74e54eso12887343a12.0
        for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 07:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796052306; cv=none;
        d=google.com; s=arc-20260327;
        b=sp50DoaTaB/iVOVNhMOwKERcwqbJHp5V5Y+GJhiFQoj0+Lda5hDyoXYUChs5sTPf/4
         Y3qZm47D8PSPWib2p6VC/oz0/Y/7uxu5tD1jQ7asBsX8cP19nFe569su/rQ+Rnimz7f8
         27T9gmS7HMpgNR4RxqGkmQ5BQAwXUWv5NjwM11E5u3w2zkU8fy6JrDcd6viN4wFaei5z
         /BzAufTO6G6C27fTdlr5Ww65NGnlvX28RLpBi63FPZwzryo0Cl3UWxzZbh62K7EJZSwj
         9+To0k689wpREhybLG5ZjGw2Me1MktsQu6CMPCropkrnujuvK1Uvsi3dSBXQvjnncuKM
         nRXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        fh=mdRp2OUxozlwK2GOV5j2OkZ78CKqoCm9n+mZanuxzfY=;
        b=qlQqEcu7NlRYTjdJzuOTgzK99na+ZhSK1x/b4jJcXe6QTaMAEXWYg3aa32cg96shv0
         7e8mGfy20C+7SCOEuEIA4g4idssKJHtB1e7qzpsUAYiZqZ5fVWI8wqAZZxNXanvEj/kI
         x97PkwIXDM/I/MqeCMmMOOjmQ2WnhInOD/dg4ceoDhysWYshYiLcj+mR5zPNPi0cDbdt
         BgC+J0l7vGltA6VbB6OUUnJh4i6uu55mOCUmmpMSt7H4qD1PmS/wi5Ig9aW1Pw1iA4EB
         Qfx385XYwEXQwAVz2sKmPhiALdAQwf3cVboEiLXWUsNy75cuq8QqWzLOEobnuNj10GIi
         asvg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052306; x=1796657106; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        b=iUMqDH8AXX9FS6qqBNtnlBd619903SbfeKlCCP98rF392jBhfK+GBFldgoBEBB3UOa
         fYepX19T12XdGAcLn2O8jK0C/jVIFveCWNdCkH+YJhDwZMssuY5io6xaFxNuDZpYSm5I
         ojz7zsxN7lpvyq0Y3iWcP87P8X4eHlNFfn8pNi5IwF11BBfzTo3AkCf9DDxPT1t7Piy7
         3Q8/deniTKbBiM4GmW+GK/l9A2AoNFYhFzImPH6ffsoTQsWGSFiWVhF0lRV7PCXbdwh5
         AUSvs1w9uFhDiX88w/WnrppK4ybjow3dBoJbOjJTJVTwgqUNqS1rgYBul7cnAMOUpOxC
         hD/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052306; x=1796657106;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        b=f3kQtNAvBCUG9HfnlUtM4NqX5mNtXHz2rJsVH68pr5m9rKCWmWjmC3yM/atujLMLWY
         4ivodBl2F5NNp6q/Y/ZvshYeyrcyPRlQAPmcWiJmwjYGGVJBFS/0P60ynqKIYBWBle/B
         LKNz+/lu6KnB1QBwnHsnrJruPjdSE00JG0+MaEax1vVp1D+vlPtRr8O8+zzhyaXMJlPz
         EPcwQQmHMEGlEtcBXTiSdnUja98X7ps70/70rYjICDpKyvc7cL9DAOKWEwV36sgNvvFy
         aYAV1JNs3bgr1l5hIy/XlUXXebUdsdHqZOFpAzrJNWVf7p/5Ff9SAO7rEg8C3+TeG3Aq
         biww==
X-Forwarded-Encrypted: i=1; AL+hErHnz0gJPOKWIVTVegkEYpshudB8LQWmrYkvRhAFOBwCvAD2o9G6sN5xNqumQjpEI51Ku55A@lists.linux.dev
X-Gm-Message-State: APuU4Z+8Dh5X/GYzGWPdoBVTg9ICwYJ7n5Qqp0syPKL0C7AD4AHBWOF5
	C/IuO4jgV3rG7Yf0LPlRCr4kOHPEZdqZJ7UlI7A63WDKyj8xmzWZTQ9wxu/vgoW3NhEe9cYzvoS
	HjPAykRtm0fZEuyBzcaWzTTGmo11Q0D4=
X-Gm-Gg: AZFdTZdYkhbu9Z5k6ar0GLeACEQggrTTdwu29FGvj9UrbnzimW1cxSnQAtzv0hHDgZm
	hPe/HJbOAWtvADf1oHBG0dZbsBin54SUzPH/Ddc24hYebTy3b0b5dgdpItZhgNwbKOaE6f2/7E2
	o4Mt17UsFZy8V5yclX3jwhROr7nSd8ug61fQs9+PQReUCOgbXV37wo6pxNG1tMUmxQCTsFtghGX
	suH8HqfcwJN/AbEo9cHqusZpPJKdZuV2mB0iAxOgXJ33ef7WimQFgXz6Yyt51s4Jgnf3Vn+MDEr
	/zPzhUNuMIvwf8by+evuhMKv2rmmBb+ieFt8zHsIn0yJ9xOP7l3fh7563Nf9ED11O9iyfPCvIt0
	NfU8+g0JqifKp1dcCGMzGS3EcsF8PQ063K0azAf4oe0D+bVh1zc4dEXvQ7XDUW0+esd+W2NEfpv
	pF
X-Received: by 2002:a05:6402:51cd:b0:6bb:db98:d956 with SMTP id
 4fb4d7f45d1cf-6bbdb98db2amr3291586a12.37.1796052305986; Mon, 30 Nov 2026
 07:25:05 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-6-koray.fra@gmail.com>
 <aw134JzylIXPJrDV@aalbersh-thinkpadx1carbongen13.rmtcz.csb> <DN8LTF94TLFK.1NGER7L964334@gmail.com>
In-Reply-To: <DN8LTF94TLFK.1NGER7L964334@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 16:24:54 +0100
X-Gm-Features: Aa3M54pgzv4GzH0FXNAsv9j3r6DHDWg4UG9COmhzHJtvEppiwG9oVaHLAWVsEIA
Message-ID: <CAOQ4uxj4=Wocz0Kv0tYhj3f9FdPqyt5ET0aXTqkebe-eWt9DJQ@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] docs: add fileattr API documentation
To: koraynilay <koray.fra@gmail.com>
Cc: Andrey Albershteyn <aalbersh@redhat.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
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

On Mon, Nov 30, 2026 at 3:10=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Mon Nov 30, 2026 at 2:33 PM CET, Andrey Albershteyn wrote:
> > On 2026-11-29 03:42:33, koraynilay wrote:
> >> Add documentation for the fileattr API.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  Documentation/filesystems/fileattr.rst | 530 ++++++++++++++++++++++++=
+
> >>  Documentation/filesystems/index.rst    |   1 +
> >>  Documentation/filesystems/vfs.rst      |  19 +-
> >>  include/uapi/linux/fs.h                |  28 +-
> >>  4 files changed, 568 insertions(+), 10 deletions(-)
> >>  create mode 100644 Documentation/filesystems/fileattr.rst
> >>
> >> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/fi=
lesystems/fileattr.rst
> >> new file mode 100644
> >> index 000000000000..9e3515dc4517
> >> --- /dev/null
> >> +++ b/Documentation/filesystems/fileattr.rst
> >> @@ -0,0 +1,530 @@
> >> +.. SPDX-License-Identifier: GPL-2.0
> >> +
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +Fileattr API
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +Overview
> >> +=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +The fileattr API provides a modern way (instead of the older
> >> +``FS_IOC_[GS]ETFLAGS`` and ``FS_IOC_FS[GS]ETXATTR`` ioctls) to query =
and modify inode
> >> +flags (like immutable and append-only).
> >
> > Note, there're man-pages for file_getattr()/file_setattr() merged
> > for a next release [1] and [2]. The `struct file_attr` man page is
> > already merged in 6.20 [3].
>
> Ah yes thanks, I was indeed modifying those files to add the masks.
> (But I'll probably finish those after having the actual code and doc
> finished)
>
> > I think it worth referencing these and maybe focus this doc more on
> > internals?
>
> Yes, I'll update the doc to reference these.
> Should I keep the doc with only stuff that isn't/won't be in the
> manpages or have *some* things duplicated?
>

You don't need to worry about duplication, only need to consider
who this doc you are writing is for and then use common sense to know
if this information is relevant (hint: all possible error codes are not).

It is NOT for userspace programmers, it is for the kernel and filesystem
developers. For fs developers wanting to convert an fs and for developers
wanting to add some new flag/value etc.

Thanks,
Amir.
