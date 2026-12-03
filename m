Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796341560;
	b=nqvcU+5atOGMgtlGKFrQyj7ckEu2yQl0wQy9jxEZY2hucax4XUqmNNa/qOcptffWzDES
	 uGVIiaXko+6t34iz+6IWcqbK6S0MYt7EZ4W4esSt7D+pagrWTkCtYGvOfgSJKAbE42Utw
	 tWcLVqjkuTYQaLkXOzrSGRGMgF/1TmFn6jM083mPdRTJ8W6s/g5fP048LCyUm7NOStREK
	 zdO/pyyMYcfMEj4MDU6QgH6KwiBRbqOTTGlGAjQoSIo/s7Skbx/JB+mJGYwe0d2xlglQf
	 6zAa39XqVzwHBbibxKQxpf7VmYRofQVI/NUYC6b22SoVIBfXbRs4nfL4zndgvSKSV7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zVPzGc7CaCALOHJ0ZrKI7tBE5uUWRqOrpicyv2COOo0=;
	b=JrGub/UBK1qyK/XfmfocP4m9xDcLEjv0MAMu+wyK9/0PdgDldPIifg0asL/28/0lP6ZM
	 m8TGfkjg0ZfveU+wiDC1tbLnHN4X6zj5gcnn0FeDY2et3bZJneo5a0fjv9hdWSPV6+bC3
	 4ErEcHAsCH0n+Nb7LlphMZpy0VUzZpqSRNAJUd5Pze+iZYyjuJz+oO2miYEpoa1O5Uwsu
	 CosdZoctkQSTUJGJ8jPhg9XGVKF0Q+GCdwrZSLNFcM8AekusGFJt3HeenRlWnWI//+cc3
	 ULl/C1coJtaGYd61+aPRFjNC+qzeS35VbEiKtzHAukplQS5+rb/0/VGNxJgerjhf+sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBEsY63D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2F4606A333
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 23:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE2F4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBEsY63D
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c515369b627so63348466b.1
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 15:45:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796341558; cv=none;
        d=google.com; s=arc-20260327;
        b=d71kirMEgACnmN+8AB7F+ixv9gjnS8V+zHwRmP3ZlpAu3MWoqu/K7pPxhd3GxYXaW8
         ELycxQK3d7H4OUVD6ouaHcGqG5/0u5R6XZWmyXexMlmjXcFyGGN3g0ju20AcXDaETlOF
         jI3jQWoxuxBt2X5iqE82BZamFw7VfOSth9F93LdomMHc0DB8bLYHFOZB4UMrs5wmFqRp
         M7GWon+eKCSn5qrpKh5NLIidKlS633so8g9Lp18ZpUAeC5+Mp+Hr3t85+f9YXml2mLOY
         FCGkIFlyJYTeE0mHb3kjN2aAaVPu2MERzpapOILcOvxwQ+PbBM8UjvjbX6TdMSdpQ8/F
         4GLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zVPzGc7CaCALOHJ0ZrKI7tBE5uUWRqOrpicyv2COOo0=;
        fh=ix637OlaRF1SUdNKuTp5+ip61HwbDlvVnfQ4APmvajg=;
        b=L9CLmdd+E13rVOQ+BslthR5vB3aZrYdgOFoIPBYReCq1vcZT/HxB75VboWymlibG87
         2ImJcbpsDIrsGVBCXEq4pRqbqJDHAV4wguk+egUBRuDwCKrrRCX4UB0Y2tBI326xbmiI
         4YgaoIQXKG7tpFy3FioA7tkFJioA7XipUUEmm/JBbPFvqR8Mp9A9GNsQIUqo/Ik+rGJR
         aOKWnKFc7xc5z8LDcSij3CcRF15H2ukIX0A2Iwz3S6XWyh4MFcBDybJc0LJHP7oBV8mM
         ss4bdf+IiaHA3j6LACtdo+WXJ4YTS7GXrDZ3WO5zGZqQSPnFnNZtRjltsX+83CUQdWS4
         NDUw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796341558; x=1796946358; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zVPzGc7CaCALOHJ0ZrKI7tBE5uUWRqOrpicyv2COOo0=;
        b=JBEsY63DaNChvzL4GvVvmxygQ0ojGeNpwhpgi5ZuHVysxLyWquOQIcQTRqpBwauT4n
         4B6SV+biQsGHJvpGOis934G7CT++QEofFZhvJGYhS/zZgsq/lrfCD0EI/ByX2WJTUqed
         fR149VmV6fKAfVhuX1cLHbNCZRcDtUSX5tkXXI/tyh7RnGgQgueWbmwSbAur0eyiZdvh
         2gIvzG9cNaV134NUaWsRIPal/uFv+D3n0mShMMRbmgiBRjBMEzwTzkWmMtH+zIiyYjUn
         9qXjsM0A/PADnagNNgyIQ82nj/leQhPHxogwEMq5jIUXhunQKaJzNIU2pE6CMaaEEQk1
         +ZmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796341558; x=1796946358;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVPzGc7CaCALOHJ0ZrKI7tBE5uUWRqOrpicyv2COOo0=;
        b=AakfjtwJGVGW7Mq/pdW+3b+g8y284EYsn6SIO3dSX7yaIefD363pEHrxujo75EK4uf
         okjiW5o3CpLFSTTUsUZPtSH4NVzhU7DQiMDtQ7pzhsOejntHaLupqQ3fqNek/BxrpU6U
         dsEzhOETgzjP2/9WqrQYFYQLPc3HKoiWNQdH8FYzhtRkvrF/SMUdUXeMXtm9lKRtPCEv
         EkH3sX5uj1mzMLgn/CeQ1ow0mmAiXzjFacrUJrjPAoDozCaaGDOxpmI7j6c6aB/M/Yxq
         ZG9NIb2s7BuBzL/GC2rk7lQ+bopBrhBc0tkHuy2ccv27tzUekl40yy5u55VGN+5HwZ7x
         EhGA==
X-Forwarded-Encrypted: i=1; AL+hErGSpHWHCjgfiz59zidpbllzSWP9CUG6LL86VXnqsmUMiG9ElcjUkp8Ei1JSkup4l/96GRYy@lists.linux.dev
X-Gm-Message-State: APuU4Z8VKndppfJ3mjlQLXUONvSg4l9y6rLGQXf9zQVYwoNuwh5sMUaz
	dYxtChvMsQj11aoXNqVJtVOkmu/5naZJ05quVW4avEpetfF0DHTGKsKPrtCH+x2cDBmleJhJ/0A
	WpxACCCVQldf6/qFq74M8jZQ43ST6tUA=
X-Gm-Gg: AZFdTZeCs2HVHsMQ+IgepJ7yKqT9/RXGapA1wphbrErj4WXWLnwHnltz+S3PvUYqPLf
	5AkHz5dWewoyJyKkcAbh1IaypZ9x/mkOjigFwMfvuXpSs+1+wsL2AP0X3j83oc+NdwAu4Swx5qX
	qKaiRVNotec5EEQVQ+dt0trBWtL8U4FGVVbshybANdgNBWhGhiQFuRhzjZJvKWmCrP5zf6NwdDs
	4Se5OwSjmZ8/0KeqemOsFsXscVQlfR1NQLSmGWDYdXs0eJtIBJwFpqtujv4haG1pI1QZRc07CkV
	oQvzNhbWWFzGVHyps3OvjhwTHLjvlqyEzSTALHAr/fhuLA5h8j6hPS8Zfg0Mk8Fh38pOldSZbB0
	sqwXReb/x81036zNZZDq7YARmjorTvX2HwBRpXPEZZWnwXa+H6xrnTyqBUpWzQAn3Mryjhg==
X-Received: by 2002:a17:907:7289:b0:c4d:28ba:f221 with SMTP id
 a640c23a62f3a-c52624d20a6mr12024966b.42.1796341558133; Thu, 03 Dec 2026
 15:45:58 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com> <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com> <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com> <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com>
In-Reply-To: <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 00:45:46 +0100
X-Gm-Features: Aa3M54oh-XtkiZ1_9Zkzi2rBbkLLsuDm--NOTqF8TrfU_sBCQq_9nBJma0TYwFY
Message-ID: <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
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

On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Fri Dec 4, 2026 at 12:29 AM CET, Amir Goldstein wrote:
> > On Fri, Dec 4, 2026 at 12:07=E2=80=AFAM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >> On Thu Dec 3, 2026 at 11:59 PM CET, koraynilay wrote:
> >> > On Thu Dec 3, 2026 at 11:52 PM CET, Amir Goldstein wrote:
> >> >> On Thu, Dec 3, 2026 at 11:20=E2=80=AFPM koraynilay <koray.fra@gmail=
.com> wrote:
> >> >>>
> >> >>> On Thu Dec 3, 2026 at 6:45 PM CET, Amir Goldstein wrote:
> >> >>> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gm=
ail.com> wrote:
> >> ...
> >> >>> >> +|                        | ``FS_XFLAG_FILESTREAM``        |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >> +|                        | ``FS_XFLAG_PROJID``            |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >> +|                        | ``FS_XFLAG_HASATTR``           |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >
> >> >>> > Still very much not happy about this section.
> >> >>> > How about merging only some of it with with XFLAGS table above
> >> >>> > For example:
> >> >>> >
> >> >>> >> +| Flag Macro                     | Hex Value  | Xflags mode | =
Flags mode  | Description and Constraints                           |
> >> >>> > ...
> >> >>> >> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Cas=
e-insensitive lookups.                             |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>> >> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Cas=
e not preserved in directory lookups.              |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>> >> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | Pr=
oject ID value flag (VER1).                         |
> >> >>> >> +|                                |            |        | Updat=
es require ``init_user_ns``.                     |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>> >> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Com=
pressed file flag.                                 |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>> >> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Encr=
ypted file flag (fscrypt). Read-only.             |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>>
> >> >>> Oh, yeah, the 2 columns for RO/RW are nicer and I can add a column=
 so we
> >> >>
> >> >> Yes.
> >> >>
> >> >>> have "Flag Macro" "XFlag Macro" ((I really don't like "Xflag")) an=
d have
> >> >>> only 1 table instead of 2?
> >> >>
> >> >> One table, yes.
> >> >> Writing all the flags there like this and their hex values:
> >> >>
> >> >> FS_XFLAG_ENCRYPT | FS_XFLAG_ENCRYPT
> >> > (Assuming you meant FS_XFLAG_ENCRYPT | FS_ENCRYPT_FL)
> >> >>
> >> >> I think it's just silly and has no place in this doc.
> >> >
> >> > Hmm, can you check how it looks? https://koraynilay.neocities.org/vf=
s-masks/fileattr
> >> > (don't mind the unclear writing in the note above it, I haven't read=
 it
> >> > manually yet)
> >
> > In my eyes it is ugly, because it looks like a page from a spec, which
> > is not what
> > this doc is about, but I can get over it if it means so much to you.
> >
> > How exactly is this:
> >
> >  | ``NOCOMP``       |   -   | RW  |  ....
> >  +------------------------+-----+-------+------------------------------=
-------------------------+
> >   | ``COMPR``          | RO | RW  | Compressed file flag.
> >
> > Less informative than your expanded form?
> >
> > As a design/overview doc, what is missing to you when you read this?
>
> A way to see, at a glance, which flags already got converted to xflags
> and which not.
> While I like this because it's informative, thinking about it it would
> be pretty useful for the
> > Please document the rule that a filesystem should accept masks on set
> > only after all of its writable FS_*_FL flags have xflag counterparts,
> > because FS_IOC_SETFLAGS of a flag without an xflag will fail with
> > EOPNOTSUPP. Until then, use get_only_masks.
> part from the first email, so developers can see how many of their flags
> need to be converted and decide if it's worth the effort or not.
>
> This way they don't have to grep around and still not be 100% sure (or
> they just make their LLM generate a table like this).
>
> > As a design/overview doc
> Personally I don't mind if it's in this exact doc or not, but if not,
> where would we put it?
>
> (I am also totally fine with keeping 1 general table like this
> >  | ``NOCOMP``       |   -   | RW  |  ....
> >  +------------------------+-----+-------+------------------------------=
-------------------------+
> >   | ``COMPR``          | RO | RW  | Compressed file flag.
> and have the table with only the conversions by itself (like in this
> patch).)
>

We are talking past each other.

I didn't mean to remove any INFORMATION that you included in your
docs, I just proposed a compact format for the same exact
information that was in two bloated tables inside one compat
table, so I ask again: what information is missing in the table
format that I proposed?

> >  | ``NOCOMP``       |   -   | RW  |  ....

is a non converted old flag entry

> >   | ``COMPR``          | RO | RW  | Compressed file flag.

is a readonly converted flag

> >   | ``BTIME``          | MRW | -  | Birth time.

a masks only flag

What information does it not describe that you want another table or more
columns to describe?

Thanks,
Amir.
