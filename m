Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796375945;
	b=2welcX+aZliOHZaxf4PsR5HE941lVjz91eXiOB2rROOEsqFTK5ZUTqtmcJxButVkT1ma
	 OwkuW+iUxyRR1bq72fn+Z8EGt/yVPjiXq1DVWd44Q49V30f3VYMbzRL4iKuZEIPrLMvWu
	 1rNIV48IrHGPGRlypKeQYUHQHbeEBLXh8ujBtUS1b2cjH/kfpU46TvtitqBpN4BcZryQ0
	 rIu4JeIZ47qfHZMjsffPUBtskl5qKafpfxGWNCNOOmMj1lBVhF6eas7ctYJO9HpSqfR9G
	 N/mwOR9gq3nXtOIlUsSLxWroFi42wwBCSQzr5JJv4eoyeTiCI3suK4rOtppNWkYnSOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
	b=3I2hThTlPswEGO7jWeSan2BufkPPYD9DW32Y8r1sc2P9AdG82nKvqLOIKhSAL8BKvTbw
	 sAfpgB5nU4ChSxhMSOdxgMo8DDJWdACUpDT4IBcTOjX7UzGYI6GJrxH/aX02qwy97lT9K
	 Ub42myKdcZ3RukwU66H8zga3jfXiKwN/+JQrCCbHG18wsmfVWC5j4qCWuW09+F1yK3ZtC
	 3aAz4b+kfP14vY/Ut567IN6UaDJ/7RhOSbA56ok7lXOD5n7uAh45JdObs8vSeeEnf0Ebu
	 j3zqXBkwBKERf3JIBKz67BK7MbOEvUVxiIy6UsSlAqpxKtbuFc49E82aAKflo+At8lA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3BswtE5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 156BD606A322
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 09:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 156BD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3BswtE5
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso1035661a12.0
        for <ntfs@lists.linux.dev>; Fri, 04 Dec 2026 01:19:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796375943; cv=none;
        d=google.com; s=arc-20260327;
        b=P0Q1hffXzBdM/ETrTLsED+OuPJpHnz1XWgHcIx+8DYJkWZe9TDoCuNdzDI9qjb97y+
         887Uf5JmWXDHBnNwpANhNISeKVnJT5SKz7bEJkC4vhyhWCYHKVBswV6y3pExglRuioNR
         Y5pjiRj3DAW+pC3jRAkygGZXTd2RGPY+eL4xFx6jYO2ZiGow0EDOSPepNMqs1GTQN6aR
         T8T/YKRzo2YqJ1XtydpCnudjgh7w7WfKH4Y3834V41M1ugYzUefWEEF/O6/nIZJ/KJm0
         3u6Snt05yJgiWZdAA29PPO+YjjLvPwuOAmhBHaPFoWV9EKuVl47fzBUiSDr5nskphjx6
         8giA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        fh=Y0t40vOKKTp7E6eq9GCkJOHQep5vXkYSvh60uHsHMPQ=;
        b=lf1Kkp6ylcYueMgxzqsxsTM0YChwv8WJa025MiVkXyhZXza6cTvm1ypgv9CXYZ4fYi
         7pfjFdZN8l7H9fx6ck/2UenH4wyRjsVg3eEtVOj6nG1qLwGCiH7/hoEP6Z9sIAXG1p59
         1KLIwIHW/boBk4ni/dxMRHSLqXzplN5n2DS2SL5vlwvRDP5OSQwTjYWHuZJyoBiYg3vP
         elkuOkrEpNMX7m476g/q3mFkrTLYnO5hDvasPSYkD1AYaleHVvSy6VQeNfQlo8GKmbdw
         6CN+ZUCQxpmY+8LvHlhwdYSWfOG478F45BHi+spx1gMFQyR72SnEwI7qFi6J+F6HkVTb
         okxA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375943; x=1796980743; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        b=b3BswtE5qw/bewKlFF9ZI/qqoXr7PyLDlZz3bKivteguaiuLJ+JTIxH4mzsxX9mkst
         BgBcKLa6zDmHYY/O7qpcUcVR4yUFs2aqco0vdn6w2ZgqFyG1D7p/QsbQjiaAiX/OlC6H
         0b6MLRxbk3j4PwTKbTExLXvek/bY+JW22UeXniPGiBmVp4qI7NmQ6knCe+Cna5ARoDNT
         7FHnR0OG3VuSqLHvVnVZCc7eo5ltBvdWs6Qq6+Ou/2Qe1rTN232QvWvFuotWw3eOt+oG
         14ZTtPoft/d5wwsW59BBJuXG1fxepyyFdOp7bL4zB0s7SwOWDm50Zrnpljs3qN9wEmDR
         A9Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375943; x=1796980743;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        b=e7BU/UiXH8JUvSZkiALhzUknxYDfqeS7kawUk9E60ge+gsgcVo5Zu4OuMJHcYKkRqT
         FPdrq9t7duI8xEUjJr5znfzJSmp3Ihxppt5CMekLj2hMWmTxzlbWdmD7jXeIssTg/25V
         KQOH/MjLb8BsGV9Y5VMLtonKeoxFikddLWLy1LmAfsdxmHaI3vib75TcLpRY8wOXx0Hd
         coMzhfKsWWF13KJmaC1RZOnE+1Wxe9tKSRIaqohmOtaSKgO+jT0L8AlSfCQ4cgXFXA3r
         aFfd+UfbXbMAhNFvYYgwJSCK29rhnLhlzhtX95FEvAFSHqJGQvX3D5qT1w5aofC3zti9
         5vEg==
X-Forwarded-Encrypted: i=1; AL+hErGK4c4yAUJMjhkcWCsUBM9CZYtlNj4R3wbTGNZhOXiO+YT3JbvaIQBhuuAvO+Uj4XxOsGga@lists.linux.dev
X-Gm-Message-State: APuU4Z/72jaFb7E4TwrEaDPKHkmC2qrN9lS84mnIXpgv2/l6/KQ9zj9S
	YZUyWKKLA7AYOOt21VjTmqQ2NIL8ykD+UeE7CFDioT7y5OILALJcfcR09Qgv8dKXk8IrklR4SPz
	v3+83vlpG4I6/Fulzsot667GP4Y0kD4k=
X-Gm-Gg: AZFdTZe41aNYZx0EzQ4IBhX/kkOhhLYM7RUjt4A7QJOSSCxNzLu/TajXv9wj4EQde6E
	U398OuiiLpbFWG95caRlIbJVwBAauqGjWq8UtSxGp+nbvqHdevkr2qHdjCq5fmiJqAz8mL9v4Tz
	Te8S8xUZcyrJ2vLS+ZXVR2L3BKcS11441+0zD/dzG2YntVTzagO0eg6iqdgHDVN8uP7JSk39hyC
	XHr+izxdX38mexCninVISJ3jzQO2o5qfs/O+664B6LbVPInAMa+Lj3HIObRl7DdZSHjB87T1zAN
	SZhvkiI+9hw6WtKBsdqktXoiUgQldAbHk6SA5F62jLHi7VweEkQ7jZUjd8ZOc8fec6bkYgvsLd4
	KFbNA4OgKOAXf9+I8eEyhBt/5MZmRvmTfXIj+iQg9gxFL+lFPPGKBSpBceisSX3pM/tNs9EvQT2
	GXrNAqO99tLPHBw5w=
X-Received: by 2002:a05:6402:1f09:b0:6bb:2a86:1a31 with SMTP id
 4fb4d7f45d1cf-6bcc0c4d0damr812737a12.13.1796375943139; Fri, 04 Dec 2026
 01:19:03 -0800 (PST)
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
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
 <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com> <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
 <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com> <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
In-Reply-To: <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 10:18:51 +0100
X-Gm-Features: Aa3M54oG9cD7ZXaSqKq3H0vdKsrSGJldKr5NNkZxC5hXQ5N1LIsJOv_pv39dmzE
Message-ID: <CAOQ4uxi46-TQ5LG7tLH9GEoepfBnWmBTb4EyXB0__69eASjpVg@mail.gmail.com>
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

On Fri, Dec 4, 2026 at 1:52=E2=80=AFAM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Fri Dec 4, 2026 at 1:07 AM CET, koraynilay wrote:
> > On Fri Dec 4, 2026 at 12:45 AM CET, Amir Goldstein wrote:
> >> On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.co=
m> wrote:
> ...
> >>
> >> We are talking past each other.
> >>
> >> I didn't mean to remove any INFORMATION that you included in your
> >> docs, I just proposed a compact format for the same exact
> >> information that was in two bloated tables inside one compat
> >> table, so I ask again: what information is missing in the table
> >> format that I proposed?
> >>
> >>> >  | ``NOCOMP``       |   -   | RW  |  ....
> >>
> >> is a non converted old flag entry
> >>
> >>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
> >>
> >> is a readonly converted flag
> >>
> >>> >   | ``BTIME``          | MRW | -  | Birth time.
> >>
> >> a masks only flag
> >>
> >> What information does it not describe that you want another table or m=
ore
> >> columns to describe?
> >
> > Ah, I'm sorry, yeah I understand now, that makes sense.
> > Basically it's "concept" "xflag support" "flag support" and if someone
> > wants to see the actual macros they can just grep the concept string an=
d
> > find both, right?
>
> Updated: https://koraynilay.neocities.org/vfs-masks/fileattr
>
> What do you think?
>

Awsome!

Things to improve:

1. The order (by bit order) makes no sense.
   I suggest to order similar to your seconds table:
   Start with BOTH, which are likely the most important,
   followed by XFLAGS only, followed by FLAGS only.
   Those are arguably the legacy least important and when
   a legacy flag is converted to an XFLAGS it goes up the
   list because it is obviously important.

2. MRW: Read-write only with masks.
   I know I suggested the name, but now it looks a bit like RMW...
   It would read better as RWM (Read-Write only with Masks)
   and would look better in the legend.
   I am indecisive about the desired internal order in the table for
   XFLAGS-only vs. MASKS-only (RWM). With PROJINHERIT
   being the last in the BOTH group, this order also happens to
   place PROJID just below PROJINHERIT which is a nice outcome

3. Some flags are implemented by a single filesystem, e.g. most of the
   XFLAGS-only flags are XFS-only and HUGE_FILE/EXTENT/EA_INODE are
   ext4-only. You already note "(XFS)" for REALTIME and FILESTREAM;
   please do that consistently for all single-fs flags, so readers know
   which flags are generic and which are fs-specific.

4. FS_RESERVED_FL is reserved for e2fsprogs, it is not a file
   attribute and has no place in this table.
   The "Reserved for ext3/ext4" comments in uapi fs.h are historical
   bit allocations, not descriptions. INLINE_DATA, HUGE_FILE and
   JOURNAL_DATA are real attributes, describe what they mean.
   EOFBLOCKS has no in-tree user, so it can be dropped or marked unused.

Thanks,
Amir.
