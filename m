Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393153;
	b=SWEC0b0o2l78MpXq/bc253ImkdKvGeBHCQ+aXDSqvTkv7lfvDZH07Xg6mWfFPl6fu/Vo
	 6EXzxh429xXYcTqZzXDAHPIbw8phcsdes/jcGjD8lmvY5pVc4Vu00PtSC7jaG/t6iwCHH
	 7tEYUmXhQPJQYs+kXpR824t+P8djfRHcxwmvm85GurDp9SrPez3p7z/ky+WdvnLzyMaPG
	 D1IPa4xKCaYN7pV1fcsPGJf/rNUns2BxuSp9yeikJnfRiRQ7EYWHWF8DlgaBgy4azOdBo
	 hq5HRmRP48PjTrtVXmtwI5drDI9YMiAD4KevxWnsZkj98tpQ70AAIlDs0yLk0qnVyjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=4PkmDat4McHOKybarwliD/j/dyWrmlJIHpFHbZjmfyQ=;
	b=Y40T1aUxv+4HdMHAglCOPMgIOM9NCgVWkYqX09D5sHu4O/vfFzRu4wCXNqn6W9vyhECz
	 GaVLrnTWVIwcxEtqFcpyJo24S9RqFI0racFA2QMjdYlXQIkGY3PG+MDO+PP6SVNrbrn5P
	 eGFOa+pQJHLYkGV4KiP4Ya+8svSy5ZUp7LapGdpaJPoNhLmGgW2Nl6BGuX+0SOcZu/jUi
	 rCMiXR3SZPZo9WUJ5Q4B7bfeRXBQ8OCZ9HgL94/+TN3YFYF/WoTsSOovfDWlGJvVBa5wN
	 z3aK+4xwl/zESusv7B1CtUT6/ZU9JALhyljVHBzk4V/JB07TLjFytMhyCAvE24HeAXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdbsWr1V;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C23606A330
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 14:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92C23606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdbsWr1V
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492f0a1b685so869481f8f.0
        for <ntfs@lists.linux.dev>; Fri, 04 Dec 2026 06:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796393151; x=1796997951; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4PkmDat4McHOKybarwliD/j/dyWrmlJIHpFHbZjmfyQ=;
        b=OdbsWr1V8ejzrCDxIYrV3vzABjjC5rcvMPjhJxG/ZUXGcGl5EBwNRhNO+pdxqaamGG
         PL7aT7ncg3NVG4/ZlUdoCJxdhxNkk04m2Elje4Abiz6ukKgcnpR9VGIq8LzZUVIx/LlB
         f+y3pexRo0FB15CpTdlIylqhx/EJpl7nRhcX9eQJo0UMVxYdLyrw+plf25w08ubjnCK9
         wpTIp3JetvyBVhtmlaE4WD/PyyVxX/nPp5s8nYSb4E4VYVw90tH7swxwUnlDOXxZ2Dqn
         CQrlp0xgtTZaUJrDawfogLp0Y+3QZrwHDrgrr5Uowyj2eTO7a+kpX2PJz6WZyqwBI3vW
         GW1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393151; x=1796997951;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4PkmDat4McHOKybarwliD/j/dyWrmlJIHpFHbZjmfyQ=;
        b=1fZwskJbE/l3UyFsy1asmSqmnoZmXnUf4POp+dz4OJBjTr5IJaf3NWMTZZcVX/slXr
         tmJqh2vjsZ6wDqOsxgDyQ0/ZXePbUs4GK3rbi4m2Cv7Pfee8Gc8tqOvGMkXaMock7a/R
         Q9pQ9cSRbkdTooinOLzsWhuEcnAL27CPOWY9J0AcpS1qpxEu1v6EUFrdGyo055qzGctw
         JxcxcuqCxUqZP41XrsQAjvtJDDKYa26rhA10i1eIFyeg3iMBTShVpNgyzEGWrZvx79aQ
         10wzZjaJgnRJxr0op8C9AKFBiFyfJjWWEe06VPsC55DVj1f6nBsIqr135SFGKRRw/QaK
         C0gQ==
X-Forwarded-Encrypted: i=1; AL+hErEc9s00cVRK1PgRPbeMMRp6OXMBVxgcficgnKA4/arSPhn2OcfkZxaJJ0Dq/tawtzuCajun@lists.linux.dev
X-Gm-Message-State: AB4q+uGs4AaNeiMRV6GrdP1ZdY9MXAo/ojeCQWJ70zI/m7Vp7b7TRGkM
	eyvtzVWBBSS3NagfPbk5EcuBAy/6YmAojL36XObMlEG9UsajsXDZU6Qk
X-Gm-Gg: AZFdTZfSl36+xHx52XKQ5CwdAshWZuqE3w28xIzXB8JsgBSoHXU+J5nR4jQRVBoSmmX
	LWme4ZPDHxQTJKJu4CHGFXTiXbDoYdqXMjVW1Aap+iYcA6Vj7tIJ+X+Rla57C9QtyQSf3TU90wr
	feGO1HUFDhp8jVGkpNd8fpo4pWfIPRk4tXjVsNST2iUdvah2oE6oe9VSWIjetKy0jZ7/uXSuk0i
	RylOwhnEaN5myH7x8izQ5lYhnZmkZazPqcaMaVChKqSsUStKCnRgs4pZ1dxkTG9bs94Z2QFphkn
	5clROimD7mRl6gnxaIc1szC+Hwhw3xZQOrWwtG0TiITpFD2IHwp5kjHUz8nrwSyi3OUaX9sQVDq
	LoMji5sWZTvENWpfVHdZQymIGWhY/CeBGA98NyreRzVOsOBpUphu9OVUfqzfHx00ubnC83q2y1a
	Pf1q0ks5eF+jX2+VK8ORZBrbboDGGNQbjCwO2GdeZRlBP+JG1DR0HkGldzgr8uklEsfLPtzOPyH
	mL+a6GVhjJm3lO4E73xYzNb8BE5M9S4U/63vgGp7/V950kbyYmMYyWDCv470z7iocjgF0zR24RH
	0GTYlIr5/DEMEyiS2/InyX8EvdKsKvbA4NEjhwc3VRjvfU0A
X-Received: by 2002:a05:6000:1a8c:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4d1ea69e301mr4586671f8f.31.1796393150290;
        Fri, 04 Dec 2026 06:05:50 -0800 (PST)
Received: from localhost ([130.192.98.149])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm5951124f8f.22.2026.12.04.06.05.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 06:05:49 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=4c3071dfff439c2a6d5f9b61affb31cc27a5745e3203ef85cb4c5fd4140c;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Fri, 04 Dec 2026 15:05:38 +0100
Message-Id: <DNC07ZA7HW2M.1DBPWZ3RCS4M1@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com>
 <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com>
 <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
 <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com>
 <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
 <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com>
 <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
 <CAOQ4uxi46-TQ5LG7tLH9GEoepfBnWmBTb4EyXB0__69eASjpVg@mail.gmail.com>
In-Reply-To: <CAOQ4uxi46-TQ5LG7tLH9GEoepfBnWmBTb4EyXB0__69eASjpVg@mail.gmail.com>

--4c3071dfff439c2a6d5f9b61affb31cc27a5745e3203ef85cb4c5fd4140c
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 4, 2026 at 10:18 AM CET, Amir Goldstein wrote:
> On Fri, Dec 4, 2026 at 1:52=E2=80=AFAM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> On Fri Dec 4, 2026 at 1:07 AM CET, koraynilay wrote:
>> > On Fri Dec 4, 2026 at 12:45 AM CET, Amir Goldstein wrote:
>> >> On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.c=
om> wrote:
>> ...
>> >>
>> >> We are talking past each other.
>> >>
>> >> I didn't mean to remove any INFORMATION that you included in your
>> >> docs, I just proposed a compact format for the same exact
>> >> information that was in two bloated tables inside one compat
>> >> table, so I ask again: what information is missing in the table
>> >> format that I proposed?
>> >>
>> >>> >  | ``NOCOMP``       |   -   | RW  |  ....
>> >>
>> >> is a non converted old flag entry
>> >>
>> >>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
>> >>
>> >> is a readonly converted flag
>> >>
>> >>> >   | ``BTIME``          | MRW | -  | Birth time.
>> >>
>> >> a masks only flag
>> >>
>> >> What information does it not describe that you want another table or =
more
>> >> columns to describe?
>> >
>> > Ah, I'm sorry, yeah I understand now, that makes sense.
>> > Basically it's "concept" "xflag support" "flag support" and if someone
>> > wants to see the actual macros they can just grep the concept string a=
nd
>> > find both, right?
>>
>> Updated: https://koraynilay.neocities.org/vfs-masks/fileattr
>>
>> What do you think?
>>
>
> Awsome!
>
> Things to improve:

Updated: https://koraynilay.neocities.org/vfs-masks/fileattr
>
> 1. The order (by bit order) makes no sense.
>    I suggest to order similar to your seconds table:
>    Start with BOTH, which are likely the most important,
>    followed by XFLAGS only, followed by FLAGS only.
>    Those are arguably the legacy least important and when
>    a legacy flag is converted to an XFLAGS it goes up the
>    list because it is obviously important.

Added the requirement to move the line up in the "Adding new flags"
section.

> 2. MRW: Read-write only with masks.
>    I know I suggested the name, but now it looks a bit like RMW...
>    It would read better as RWM (Read-Write only with Masks)
>    and would look better in the legend.
>    I am indecisive about the desired internal order in the table for
>    XFLAGS-only vs. MASKS-only (RWM). With PROJINHERIT
>    being the last in the BOTH group, this order also happens to
>    place PROJID just below PROJINHERIT which is a nice outcome

I used RW/M since IMO RWM reads even more like RMW than MRW.

> 3. Some flags are implemented by a single filesystem, e.g. most of the
>    XFLAGS-only flags are XFS-only and HUGE_FILE/EXTENT/EA_INODE are
>    ext4-only. You already note "(XFS)" for REALTIME and FILESTREAM;
>    please do that consistently for all single-fs flags, so readers know
>    which flags are generic and which are fs-specific.

Added the (filesystem).

> 4. FS_RESERVED_FL is reserved for e2fsprogs, it is not a file
>    attribute and has no place in this table.
>    The "Reserved for ext3/ext4" comments in uapi fs.h are historical
>    bit allocations, not descriptions. INLINE_DATA, HUGE_FILE and
>    JOURNAL_DATA are real attributes, describe what they mean.
>    EOFBLOCKS has no in-tree user, so it can be dropped or marked unused.

Removed these.

Thanks,
koraynilay

> Thanks,
> Amir.



--4c3071dfff439c2a6d5f9b61affb31cc27a5745e3203ef85cb4c5fd4140c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRJ2XvJtXGwULYEerQ0bnTtJTDoOAUCaxLIswAKCRA0bnTtJTDo
OJtRAP9XbZjGAPFn5XGS5wRcIVm1Yl+wSwraGLxoKivpov7IFgD/UxDY/Z95lKUE
gToRcZylpsCkSPCvrzEHSOD4tSVgBQ0=
=xF7/
-----END PGP SIGNATURE-----

--4c3071dfff439c2a6d5f9b61affb31cc27a5745e3203ef85cb4c5fd4140c--
