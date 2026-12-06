Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796577348;
	b=jx2GcJ+6/M0IK/9uFphr0gyqqbTrnQIOeaXCZNifFEqkdU+3MHevBrND26kqb4taeB9P
	 RyIFuX0DIzb6ug58bXVDe23JUAxJDkgTACHBqhC/ELj30zhLLKZiErTyAkvbk6cqTe8zW
	 5HgJkW48P+TLu56ETltsMID6WJsTTaCW3+cBpGCskgBDJrC0DHicFDKYCIrWNvcGqidkD
	 Lr5sPC6Ydjum0U4iVUWfj3bNwVVxRnnR9bayOVK95UfGVjMtOAGE9Ykuc6H1RpIGReKq5
	 ceuHKc+EEa0YWsPLXyOzVfLd7d1g1FVqaTl4+Kg9R4QJqGKZct1dViUrvzMitaDfrQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JHCpiyWrjcepGYMKrqIIzcS5qHnUalUHGsguWh6fwHY=;
	b=xgGur0FJdUfuHPrsHiL0fbrH+1E82ParwxdoM3vmEPWX1vRwuUuJp9rxFkEbTK8BHHHc
	 01zT4xuptiAQqfKRaMJpKbq8/YrNsdLItLZGnN4MCVpfd24vIToblnvCwFnxMei2LK+++
	 2kb9g8oZw1LbnbleIskUwXuPxtTgJDEL30QhXneeISI7F2J+hHvAIPe6GKQ/leqdQaWr1
	 ofBUSiKQZ9Tlx1sJ07q1CtUnNDXhsY0u11mjQkvq64Jn6d5TVbjsvBzXAxHBfjXlmx2my
	 zmvCEvUOM3/bBm08Hny5DGRiMNrIzgR9OBcAfUghqMT9/DKP/ox/nvyfjb4DxgSDCqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlNy1rjJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C40A606A333
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 17:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C40A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlNy1rjJ
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso3495100a12.2
        for <ntfs@lists.linux.dev>; Sun, 06 Dec 2026 09:15:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796577346; cv=none;
        d=google.com; s=arc-20260327;
        b=iRlfox93QzV6JT49tZT7j4u0M/bgJVnZzcXikD/sjpClKqatDvsaBxnMlRSwgGUsLC
         gDI1FU3uijAOJBdiM8P3LX3TUsAGyaDpJ2DCuUEXxDw6muTRAGvIkWdSTuChXQDT47fh
         zZsRo5xgwpPEPwYbXpqHqVUJN6VAis4DzDGyksgdvM8l/1ep3AexpCTNr6UjXMnDd5GY
         c1ik4HcRDfF+eH2BjdE/ChNj6DG+fWvUbWUNuSF2r5eyxM4m/gCmrkS/nsMKH75ywnlh
         UWXpmJo4skkFgOFU/yoSj+bcBMOwA0p7PBjpXXp4JwzzL9GjiCAnRsRJ5lceSDp4nU1+
         sBBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JHCpiyWrjcepGYMKrqIIzcS5qHnUalUHGsguWh6fwHY=;
        fh=LGfwgmL4/NJivhB8pP6KtWw7ZiHysrz0HGWNt2c68PE=;
        b=lE0WLksQJdtTKSHqZSyOtf9snIJfLqfPkirrGeWMSBrvIpEVU/UYjg+pMThOq0t0Er
         Rxb9E7BH0OeNlAPJSbdTLPe3q/Bt8/4IVDy0wZmK2Dh10OMNEbXxEFHYMXTIqoUmnanN
         6bpaLTWXBIjQm7fJZGeaXwEZtlf9PFuUpbZU6NPHZ7fOgwot9SP2rpzpBlA4OzQBBytO
         328yCZv2EB4tn7KFweT8llu/bVWTfOGAbxvLbOjYIU1/iXDSPwdeaRaV7yda+TCeoGBN
         bHzzxXewj7CQpiuEF2BsNiK8gqzhlJ+5/so3Z5UFrDmvKEKyoG0A87jjo/wcbawtMIwb
         hROw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577346; x=1797182146; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JHCpiyWrjcepGYMKrqIIzcS5qHnUalUHGsguWh6fwHY=;
        b=hlNy1rjJ2EbqQ89IgJfsGgEyubXKBfnQ/HPGdkSXZYYq/339uRD7u4SpHwgrxfROSK
         /yu/b92uhnnCG5e0D0bw249VXxhxJj62OJrXd3Yf7ngB/1sRhRll5mG4eDSBXRn/NbFQ
         Rm1LHXF4Wzn3k15IQndZADEODUQYssRQ+sZxgzOoEGKbm0BHNkR/zZa379LFO7WEPHmG
         QI7WvghdTc8OTmqJSM4HI3z1+FgD0SdSyCquA+3U7MFxfVdKQJsBqiE9PKt8zBcQdsip
         tkrG7TNWNx9borLsNuNauqPYHPUQXE0j3FolZZaciO2JzydzRuatnzWE5WLg7bsj/1EF
         F1iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577346; x=1797182146;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JHCpiyWrjcepGYMKrqIIzcS5qHnUalUHGsguWh6fwHY=;
        b=B8DqbZLI8osq59K52HrRkblkmD9zIIDaY4uyXYI5GUXql9CCX3R+Ta99x47yXdLrPo
         0RzS69DxLh8UnnHXvLQ+cNPZ5TqIRUzKcK6ZhJYQ5cq8vpMr12nCQmyXIe5f2g7yu1mP
         EpbZDDUwgQP8pFxEydgMfQe1+2RUDObG9Wk8kjmgspdY4q7AWx/lNPXb0zKsknNvpHas
         JEfj0R7TD9ZUr1T49JfVmKGxpsc0Pt51jFUuNh4HK1lkCXrc8slM3/+e5IJlyS5IFhe/
         B/iTMyGYJ0HNYq2pE/pI+garNxQwtqcysUJkkZ5Y4lXV3Df+4TN/9FRxxdbB6YiIuvaW
         h67g==
X-Forwarded-Encrypted: i=1; AL+hErFnigeaKJD54MzpaWZvj3QCB2/yQ2jgfGnQ4gp+UANoLo2RqNOGhokq2iYEaI2nCqNdPeME@lists.linux.dev
X-Gm-Message-State: AB4q+uFZ8He/5oS0ZeepNSe/iCA1B7UdEDwSwE6qUIavturvIJqKVX9o
	oTY9/fmbp7bcqtljUV6SCoE7srZgyTLBl7KVkTQ8QdAPXRctl1/kWY+WxWXXgjO83IvTWGgbMzp
	6cFFvYxfYmSrcFrQvNm3GKWKhTSn0cXQ=
X-Gm-Gg: AZFdTZfFV9EP+7fC+w60DpgAK+nAW8T3P9p/4F4dd1rvcmV/9cE0g7sxR7qOUeoXVys
	aUojiMK9DfPI8TLDEdCtQ8L4yOuxt4pW5I21mLvx8TSM1NCS7OmHrV0/BNDTVcBVRupHybO3OLf
	88NhFHmspmyvXz83bi6JiIgYCLG/sMtL4GuatrGnpFfJMC99Ug2EwznM0LfjV9CRh2coy3PLFE+
	HSuNWu0IRw5bMdEq9/SRKPuHN2Oca4kXhqNqhlL+u95CGIznQH8rUovkzwfyCOUJUEI2Tpam+P/
	+IG/avoaQa9sb25QSLc3k9p4ii0pcNl0OPoxx+L8JLAaKTHgGVVK6fc7AZ610LDy/dBhnOXfo53
	bw6jvdc/ya7pJaE57OYwCe4PyCUX71P3Z+bNhpPvLqBuU/478XLXMhZe9n4b0iytEUV+b2w==
X-Received: by 2002:a05:6402:3716:b0:6bb:6a9:b1b7 with SMTP id
 4fb4d7f45d1cf-6bcc0bf952amr3886839a12.6.1796577345348; Sun, 06 Dec 2026
 09:15:45 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <CAOQ4uxjZwCwy+01wVG6M_zStJdqva1NXkePMVkknzzN8h4tWxA@mail.gmail.com>
 <DNDPQV97FOG7.P4FYT2OKHQYQ@gmail.com>
In-Reply-To: <DNDPQV97FOG7.P4FYT2OKHQYQ@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 18:15:33 +0100
X-Gm-Features: Aa3M54o9AvVoCNH6cv9_eQwrNDLaeR_gpkq1pr3kezJURnnpBfbsdq_MejYlfAY
Message-ID: <CAOQ4uxhoAFGTdE3TBihYuR7jfLjqAMpZ-4r_jBf8GhoQCQ8F7A@mail.gmail.com>
Subject: Re: [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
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

On Sun, Dec 6, 2026 at 3:18=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 3:01 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> This is a follow up patch series stemmed from [1] and [2], splitting t=
he
> >> _mask change for the fileattr API into its own separate patch series.
> >>
> >> The series extends the fileattr API with xflags masks by introducing:
> >> - fa_xflags_{rw,ro}_mask fields to struct file_attr
> >> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_=
masks
> >>   selectors to struct file_kattr
> >> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
> >>
> >> These masks have the following semantics:
> >> - rw_mask:
> >>   * for filesystems: advertise which xflags they support changing
> >>   * for userspace: specify which xflags it wants to modify
> >> - ro_mask:
> >>   * for filesystems: advertise which xflags they support only reading
> >>   * for userspace: ignored
> >>
> >> This allows userspace to not have to do a RMW cycle when using the
> >> file_[gs]etattr() syscalls, avoiding possible race conditions and
> >> simplifying their usage.
> >>
> >> The series also introduces the missing FS_XFLAG_PROJID flag so that
> >> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
> >> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
> >> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
> >> any new xflag (like the one proposed in [2]).
> >>
> >> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
> >> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
> >> converted to the new mask API as an example. Old programs will also ge=
t
> >> these new flags, which should be fine since xflags were made to be
> >> expandable.
> >>
> >> Documentation/filesystems/fileattr.rst explains how this API can be us=
ed
> >> by both userspace and filesystems along with the various semantics (it
> >> doesn't go into *too much* detail though, since that would mean writin=
g
> >> the code itself). The rendered page can be found at [4].
> >>
> >> Please also check the specific patch comments.
> >>
> >> The series has been tested with custom xfstests [3] (generic/816-835,
> >> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> >> quotas and extent size hints), Btrfs, and F2FS.
> >> Note: these tests were written by gemini and not manually checked,
> >> before sending them upstream (if needed) I'll have to review/rewrite
> >> them manually.
> >
> > v5 has "conditional RVB" from me on all the patches.
> >
> > Good job!
>
> Thanks!
>
> > I think that for v6 it would be good to upgrade this statement and take
> > responsibility for the correctness of the test coverage.
> >
> > Fully reviewed, fully tested series is a good candidate for merging.
> >
> > But also an invitation for more reviewers that arrive late to the party=
 ;)
>
> Yes, I can do that.
>
> >>
> >> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> >> (generic/832-835 above) when using a masks filesystem, I haven't
> >> investigated them deeply yet since I would first need to understand a
> >> lot more how overlayfs works, but the robot's report is in [5].
> >>
> >
> > This comment is (hopefully) stale?
>
> As far as I understand (aka the bot tells me), for the bugs reported in
> https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs:
>
> Bug 1, 2, 4 and 5 reverse direction are fixed.
> But 3 and 5 forward direction are still present.
> ("only the mixed-layer copy-up edge case generic/835 remains until
> overlayfs gets full mask support.")
>
> Bug 3 should touch only ovl code, while 5 needs some VFS part too:

See my reply to patch 8. Overlayfs should not report has_masks
for now. that will fix bug 3.

> "So fixing Bug 5 requires a small VFS hook/flag (so stacked filesystems
> defer mask conversion/validation to inner vfs_fileattr_set() after
> copy-up) alongside the overlayfs changes."


As far as I can tell, Bug 5 forward is not a regression and not
specific to masks. It is the same issue as rsync between two different
filesystems: attributes that the target filesystem does not support
cannot be preserved.

Later on, overlayfs could do better with masks, by advertising as
writable only the attributes that can be set on the upper filesystem,
but that would be an overlayfs improvement, not a VFS fix.

I don't know if we should be adding this test, but since it is not
a regression, it would not block this patch set.

Thanks,
Amir.
