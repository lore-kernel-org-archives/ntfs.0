Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796340596;
	b=4p20jpRH3d9uwzoIhPbC4ZMaCOYmUMRYhhqlXde5anXzSOP92JmGXcvko0t4og0RFZCR
	 J/cOBFn5tp0pRqEApN2cTdzuM63euA39VnWoY+83rNg3nJ1HKsx05G9p8tuHk5LiAnacz
	 urXqPrXqPJmFo2YvoPGwgeAnDRc61Rvq385NxczWuQeRR/FxjCBIPyKot5CsRI8kxvwlf
	 kroWNUJKU9tL96dR6PH50l6tpX2ZNofYDqe35HVSkCJgaNHgJdrjuXZGLShiF5AMvN07r
	 24W/Loq1xzHADbiDZzuYoR/4nErYdcN5CxWAmELOuRs8Bydh8Y6oDWSr6U62AE0I56Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
	b=iGByY58AnfmTuJFnsjhV/9Lavl590j9bWtwYxZfECcMA8oeM0FbVF5chFKLpQHJK/w0f
	 MmBGn6jYbqWXTAWTLjducHRoxrlXmSsyvsJwfVI6Zx0ydytaFVUnGbxWjIZRs7XeikRZS
	 ltd/mHeLjfxnDwSiYVMAr6PDQFChJ4FK7gw2ah/C6VPO8wawQMYx73jq9LYBQ89kPqeXw
	 R+Xcq5dDb0mCXu83RlF4XEVy0VPC8nR1pW73qgdR4tjLTDxIcdsxZazmrbulKL6MH19gD
	 q2n7cBoe7a7I8vstmdYf+HbnuQPFIeq0mD5WY4ZOUojezxoYCYFWZdf/fhCWmQ77r0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvE1JbGG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E311A606A333
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 23:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E311A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvE1JbGG
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so544876a12.0
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 15:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796340594; cv=none;
        d=google.com; s=arc-20260327;
        b=PxMS0uML3G/Qo46blcpfyPEDWZqsp/GHNiy/hpiYTOjdGn4PmvhC7AJV8/uhXN8mnQ
         +B/1xhaFN9k8uk5/1cgdsORrhDBLKh3RODLvstNMKeyM/qym/jAbDIApwpQ3oQYlPwIU
         CfqR5mgqz3reUUzynMZxcBszZDjXJD/KsbKSWLlqGOztWeP0tr3twN8hRJRxyfGhlluX
         vn1lONL6PljxBEUd15rnG0+0vY9ZfpBswOUZngc5Val9s7X7aue2M3SNp9k4QrA2Tebe
         cfqgvjjxurjrYH+egSjX0rrfpgx4DCSi5gonLkgd5JVShRDIe0dEKuWJ4EM/v95fy6XB
         14EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        fh=4nEXme6LCpaVw802BeKdJ7WBsqElbCkGBECPdyYBTPo=;
        b=eo/mw+7pSAQ8Wo+x4crGSr7FEp6boISiany5O7sBJATOIHaZnPFDz2e3K7ZfLIhLod
         WXp95b3T/0nFE4YFHyiPo8rk8x8ZHzZZUa/MLdqrUO9cyJGObZ2gAbo0+4k8CiHk/t72
         JGADUe3+Cy3//3w3NJPgNKk4dQWsIjusSIEFfAQvcw6iGCQcIv4j7aSi/JMKubagSSAX
         N6JlCCUYMi0l8Ud/MpPealk33+eWkrxjlbtUaq/frxD4zutUZ/l0+n/++zWFEAf6RUVw
         4e1ciTJ4aPBy9hvqT9JaBKzOFNvJC2GXEzBZ7wQcC0pxT0zA9nOlFngbg3q5aYeId1Xy
         ukew==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796340594; x=1796945394; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        b=vvE1JbGGdruhGPpI2bGABAwFctdtm1/EbD/AkkGEicXIqVVTg3NixA9HDxwTphYYam
         5PdxEL292M2La6Xg8LSKqLaOZz8sRJ1C9EegQV2U3p0BXXyXokcXvLtHXE6l1VjNJzvz
         Vei/rLrA3Hh26omaSoVE2MuPXO99Erzt9DMcebnkP7bU8Fv4CjjDrRqbVuIPHH26HlRa
         cgr5jHzqUvhe7kJJo83GaJ7cZC4ZF/MYSU5NYbP3ShMD8QWf20tGfIL3UI7cIiVfj0UU
         pzyABOKyAZWap+HNdWlHRFrgbEgu0q1XbsGsyTYKhAShqDu3nRG0IVba+QNUieN3NCQa
         L7Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796340594; x=1796945394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        b=QDpOplLvy3KRRwPTN3RVQfSSVAACmur/bxAVxvJ6I8zXsJ7CSIrQyvvZzs9gS1cOhE
         /R9z3Z5vWW2OBaGMCwWtGq8is7uBpXi7mVbzjewFU9AhLLfjSr3D8K/VqPTjd+JSak0V
         9C6ia8j/idI7eELn3gn2zQDGbRprG51Ywsd8P/eabF1Fi/ufXUcXGzmiqDtXluTQuhPX
         AhDlDuUb/LDz3dPEbWKRVav42ff4jdgip4Dz3487JklHF+J9VdyjAf2lUTXdwv1uKEnL
         WXbRR+I0THTgsgzBlWicWTYWRZEKvk+qEU4kRoaycsAS6+Wt2thS6vQeOETY3V3f5/5j
         w6nw==
X-Forwarded-Encrypted: i=1; AL+hErG0JpWbRG4+KKj/AOkkxeixThQ2F2bdWnaiYnbpt5MGOU6pAmHlLolQ6bCrLEE6a/wsR/kl@lists.linux.dev
X-Gm-Message-State: APuU4Z8B6UDsdxveLK/Njb3GcAsu7gie1ff+Aj3Urn6MgAYmtlgy9Wwd
	3WXwn+1t7EeB2+vq25XI2UhEihPvKnBdlhYNbYFI/HJXnYaWUgItW8ri7Ll+FGBvC5m8QbUv/ht
	HU/SeAiS9WCVMqQXFYHoXV/Ap8kBRcbU=
X-Gm-Gg: AZFdTZetogHPUgcHr+7byroP+Wbb3ZV7d1V56JDmz0soweQ9lp5y/9wncdvoggwUGO5
	avy1AqHuS9YfSVpsTqoSrVZXdcBaJt/QA7ggVD0GBYCcyEEafgQ71e5DqNx7BQC6qc5GWX1eH2Q
	yO039T1//NwrI/wurOknXH8GiP06fojpMiWtjd1BUxLMHjOanab6K8ymfaoLNKgryfvcrnh4owP
	/1z106t7bTH9vk7803dGRMzQXQBXXRQjI1zOmz3mY0ARlZBDP//fA4YaNL/25bYgPmC6HHQ4zaN
	b1r8eylJqLdIZhqK88Sqszzj8IJW54cZqeTJkG+Y360ZJVMud4SQk1S8b3rZR7loT/qTgElbrb8
	8YS2Gl7EgB2QBEatNYGh/MnMs5vFI5f/Vpe9n0UKiq6e55GNzkO+T0FwFuAHXjeEiAzrxiQ==
X-Received: by 2002:aa7:d597:0:b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6bc9c465d8emr1701287a12.5.1796340594326; Thu, 03 Dec 2026
 15:29:54 -0800 (PST)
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
In-Reply-To: <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 00:29:41 +0100
X-Gm-Features: Aa3M54q8eDbaNIfUxF3EMJBl4UDGcttQvEV1lrcjFz5DYdtfaMQY6DF2kqA6SSA
Message-ID: <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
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

On Fri, Dec 4, 2026 at 12:07=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Thu Dec 3, 2026 at 11:59 PM CET, koraynilay wrote:
> > On Thu Dec 3, 2026 at 11:52 PM CET, Amir Goldstein wrote:
> >> On Thu, Dec 3, 2026 at 11:20=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
> >>>
> >>> On Thu Dec 3, 2026 at 6:45 PM CET, Amir Goldstein wrote:
> >>> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail=
.com> wrote:
> ...
> >>> >> +|                        | ``FS_XFLAG_FILESTREAM``        |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_PROJID``            |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_HASATTR``           |
> >>> >> ++------------------------+--------------------------------+
> >>> >
> >>> > Still very much not happy about this section.
> >>> > How about merging only some of it with with XFLAGS table above
> >>> > For example:
> >>> >
> >>> >> +| Flag Macro                     | Hex Value  | Xflags mode | Fla=
gs mode  | Description and Constraints                           |
> >>> > ...
> >>> >> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Case-i=
nsensitive lookups.                             |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Case n=
ot preserved in directory lookups.              |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | Proje=
ct ID value flag (VER1).                         |
> >>> >> +|                                |            |        | Updates =
require ``init_user_ns``.                     |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Compre=
ssed file flag.                                 |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Encrypt=
ed file flag (fscrypt). Read-only.             |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>>
> >>> Oh, yeah, the 2 columns for RO/RW are nicer and I can add a column so=
 we
> >>
> >> Yes.
> >>
> >>> have "Flag Macro" "XFlag Macro" ((I really don't like "Xflag")) and h=
ave
> >>> only 1 table instead of 2?
> >>
> >> One table, yes.
> >> Writing all the flags there like this and their hex values:
> >>
> >> FS_XFLAG_ENCRYPT | FS_XFLAG_ENCRYPT
> > (Assuming you meant FS_XFLAG_ENCRYPT | FS_ENCRYPT_FL)
> >>
> >> I think it's just silly and has no place in this doc.
> >
> > Hmm, can you check how it looks? https://koraynilay.neocities.org/vfs-m=
asks/fileattr
> > (don't mind the unclear writing in the note above it, I haven't read it
> > manually yet)

In my eyes it is ugly, because it looks like a page from a spec, which
is not what
this doc is about, but I can get over it if it means so much to you.

How exactly is this:

 | ``NOCOMP``       |   -   | RW  |  ....
 +------------------------+-----+-------+----------------------------------=
---------------------+
  | ``COMPR``          | RO | RW  | Compressed file flag.

Less informative than your expanded form?

As a design/overview doc, what is missing to you when you read this?

Thanks,
Amir.
