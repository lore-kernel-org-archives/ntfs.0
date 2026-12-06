Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566711;
	b=U/ieJz5hc5MtcuDv4GI5QbtcbgJ6CsBf9eQzxsisQWDSxnAGginccKY2jUWis+WxKJHs
	 J1k6nmtDla4cftJEY52oJ24rhhZV/gslkd/HgohfCSMO3bH4v0GjKxEauBSD8sosSvSiT
	 MGWnUY3+bCjv7Qew0uKCo8zygbXleRqDZomZHVNIFWj9T4tfymnJ8zIwlocGGKYrKlb1W
	 WEqVQUScfm9NMObCt5LscwWUMz3FRWasg0GRhTDpb42IGbzkxeXw4UiIwAVwS1YoYBq+i
	 nfvSQJdsXtx+VyeQ0UNLWuWx2Hjs0NphE/dTTFc8DmmbAw8MLx4AU+xY1NXuxjj4Z1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=1Hs+cstTuqu4jGFOuczoC6oR8Ddz+AjV/ckEJP1K1SA=;
	b=huFmbeGjDhyqr6y4PCW7FTzDT7BGENVmBwLFzIf94ysd1iwxFX4xlkYtmClpoIXQnIzm
	 bvSQipACqM4P/IO3I6y+yjYX+FQumu2RMLcfo8VZRxgiDLSndYufcUDl1gNeW6Hke2ijd
	 t81m6QFl2xu1kRf9C7DJvXuNNCEeobNSV4KO+wnoAKGXt32XuaeNeKWKxWsdCYFXBBR4I
	 FbJyxoH2xyl0mGBhXeLQw/U8+cToWshU8le0CZpHt5aYdUz/4HMAG5bb3JM/rqpJWChNo
	 idjtb26BF6ttL9zRZ44Nc005EnC0uyRiHy2t78eIgda+qvpHAai2XglS8aheH6FGZnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdN5O+h4;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B96C606A333
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 14:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B96C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdN5O+h4
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so17136105e9.2
        for <ntfs@lists.linux.dev>; Sun, 06 Dec 2026 06:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566709; x=1797171509; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1Hs+cstTuqu4jGFOuczoC6oR8Ddz+AjV/ckEJP1K1SA=;
        b=TdN5O+h4a9bvgaNqP6TLy2E4vLGXzW1kuYRDdOqWQgyrivYRB5uJPnvve52xcjV1aa
         vZzkRhuq6+GTDkmhupoH3gqy7c4WBT0ksp8poD3bjpoVG2nQsSfxhmZ29wo8qlzj5jCJ
         suxDDBuYojgOLyLR/YGXmniIuCr0izkUhKwPmCzrMm2TxLnUYg19bBRn/Hk9e2CuP18N
         /O0I4llRdSXZnDZ00C7/cz/AUfv5rex6hykYo4PYAv/C/HYmWrQSNW3oZKYp/9z/nslX
         L6Mr1PTOrLnp9j/fwV/Qw/AAyWr4fL69c3hRO6PxXwilhZbTCsisxSdBiggZdVttBpA9
         qbAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566709; x=1797171509;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1Hs+cstTuqu4jGFOuczoC6oR8Ddz+AjV/ckEJP1K1SA=;
        b=xA+StD+ldUhbdfKRYWFQROeI1O9tYS/BbiGKWg5ypUVwwo8wKZS2iyhoPiQL4gRvxu
         qoljeUK1wCSpiI9OeIHWuiFK4pwfRAPqfj12aJ665xF9BYnMmB/r0AvSuRcztR8s7fNv
         t8HZ5hRkEk7k1KM3xNy09Jeqck97PHD+8fhmMW3Q229+DwUWrICw/MmwPmVNAvRa9j6E
         KyAOVdlhe/sJwYBr59pnFZ1PAkUUHl7YxWGFD0IfTxMw5ADJUXGnkmAJaltXNrm4d8Ya
         QMAcikZ9ppGoaCnHx8xxeCqe6gnFvQjwuGX0510VobkeWPrsMuissdu3UgeLcG31QkjB
         Mwxw==
X-Forwarded-Encrypted: i=1; AL+hErEjx9hbb73B6yxIYYjH4j+juZtmnAEIvEY6TVuIZ3cQOrobVAT9BjP14G4FD3ESAOhI8amP@lists.linux.dev
X-Gm-Message-State: APuU4Z9xMMHqQ9oiqRKpPGHwuX/nLS30kaO4FJFRcq96KT8OJyNuyTm7
	YMWvuuu4+vk4wbS5C5H1TAPdLtvtjQkESW5YmwnyCkLoPay880AqlZgm
X-Gm-Gg: AZFdTZe7hLTmWIODoXnEKcCIMlpiI6fQ6yJJBVwFmMY1N30bZ6BxBMBpUVxTQMjZAqC
	s4XboYrxgTtG3gPDHEyho/nCWF7mPmtCR7VshcF92EY8TEdKBeEPBKmDmjwZOAoUWiwhQtXS7o3
	AGoHZcuIBFVQvOAcHyDKBd4GtWblGG5P+RucG3w+yYo2LBkr0o5tjsrIcDZ2I6hj+vwPCKFTpPz
	fWQhp22EwgVCLLiT6sOONoLRT1KHok7DHFEueuFFcx5f89VahsIgTSk09Ki88rOKN9MgD78fXob
	5I/E3wtXs9byuY7T8okoL+yp3A7m7/7JCWEoQ9y0RL/E9CkUt4xF+vcObLh8vVdBRz5J3TZidnS
	E4xazFMg5udW9lL035cbG2LZDVRuEKl1pfZQ2M/CYy27sITs7j/emNr/i1Yj+y8DaJFFBk0S0Du
	hPPUPn9eaHynHIaZF9/Vg7ub2v9tJpf9dPIlw6TdnSGSq2ddR8aaTGTHeVzDvZylJu/fshAbmfw
	K6RWWAHr7Jam9QN581FpdBgpOp1X62QZdFHfKLsY5L6/rGksYjBJ4n8M5ZD3iabOlvPzoPCmadx
	S0LqDcK0dGYsyxg2AzSJDzs+aeU=
X-Received: by 2002:a05:600c:e551:b0:4bb:fb24:c508 with SMTP id 5b1f17b1804b1-4bbfb24c6dcmr20233615e9.11.1796566709354;
        Sun, 06 Dec 2026 06:18:29 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1714d53sm89729635e9.1.2026.12.06.06.18.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 06:18:28 -0800 (PST)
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
 boundary=4be41995a1213b3197a1af467d08c042df15411fbb988756c653c77497ee;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 15:18:26 +0100
Message-Id: <DNDPQV97FOG7.P4FYT2OKHQYQ@gmail.com>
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
Subject: Re: [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the
 fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <CAOQ4uxjZwCwy+01wVG6M_zStJdqva1NXkePMVkknzzN8h4tWxA@mail.gmail.com>
In-Reply-To: <CAOQ4uxjZwCwy+01wVG6M_zStJdqva1NXkePMVkknzzN8h4tWxA@mail.gmail.com>

--4be41995a1213b3197a1af467d08c042df15411fbb988756c653c77497ee
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Dec 6, 2026 at 3:01 PM CET, Amir Goldstein wrote:
> On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> This is a follow up patch series stemmed from [1] and [2], splitting the
>> _mask change for the fileattr API into its own separate patch series.
>>
>> The series extends the fileattr API with xflags masks by introducing:
>> - fa_xflags_{rw,ro}_mask fields to struct file_attr
>> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_ma=
sks
>>   selectors to struct file_kattr
>> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
>>
>> These masks have the following semantics:
>> - rw_mask:
>>   * for filesystems: advertise which xflags they support changing
>>   * for userspace: specify which xflags it wants to modify
>> - ro_mask:
>>   * for filesystems: advertise which xflags they support only reading
>>   * for userspace: ignored
>>
>> This allows userspace to not have to do a RMW cycle when using the
>> file_[gs]etattr() syscalls, avoiding possible race conditions and
>> simplifying their usage.
>>
>> The series also introduces the missing FS_XFLAG_PROJID flag so that
>> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
>> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
>> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
>> any new xflag (like the one proposed in [2]).
>>
>> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
>> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
>> converted to the new mask API as an example. Old programs will also get
>> these new flags, which should be fine since xflags were made to be
>> expandable.
>>
>> Documentation/filesystems/fileattr.rst explains how this API can be used
>> by both userspace and filesystems along with the various semantics (it
>> doesn't go into *too much* detail though, since that would mean writing
>> the code itself). The rendered page can be found at [4].
>>
>> Please also check the specific patch comments.
>>
>> The series has been tested with custom xfstests [3] (generic/816-835,
>> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
>> quotas and extent size hints), Btrfs, and F2FS.
>> Note: these tests were written by gemini and not manually checked,
>> before sending them upstream (if needed) I'll have to review/rewrite
>> them manually.
>
> v5 has "conditional RVB" from me on all the patches.
>
> Good job!

Thanks!

> I think that for v6 it would be good to upgrade this statement and take
> responsibility for the correctness of the test coverage.
>
> Fully reviewed, fully tested series is a good candidate for merging.
>
> But also an invitation for more reviewers that arrive late to the party ;=
)

Yes, I can do that.=20

>>
>> IMPORTANT NOTE: there are quite a few bugs with overlayfs
>> (generic/832-835 above) when using a masks filesystem, I haven't
>> investigated them deeply yet since I would first need to understand a
>> lot more how overlayfs works, but the robot's report is in [5].
>>
>
> This comment is (hopefully) stale?

As far as I understand (aka the bot tells me), for the bugs reported in
https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs:

Bug 1, 2, 4 and 5 reverse direction are fixed.
But 3 and 5 forward direction are still present.
("only the mixed-layer copy-up edge case generic/835 remains until
overlayfs gets full mask support.")

Bug 3 should touch only ovl code, while 5 needs some VFS part too:
"So fixing Bug 5 requires a small VFS hook/flag (so stacked filesystems
defer mask conversion/validation to inner vfs_fileattr_set() after
copy-up) alongside the overlayfs changes."

> Thanks,
> Amir.
>
>> To help me develop this patch series I used Gemini 4 Hydrogen/Neon in
>> antigravity-cli to audit the code, find edge-cases, propose possible
>> fixes, develop and run the tests above and help with
>> comments/language/style.
>
> Thank you for disclosing that.
>
> On a personal note, since it's hard for people reading that to know,
> I would like to say that your work on this series has been an example
> of good use of AI tools, with plenty of supervision and personal judgemen=
t.
>
> For fairness, in my review of this series I used AI tools to help me find=
 bugs,
> check bistability and suggest code and wording for some of my comments.
>
> Thanks,
> Amir.

Thanks,
koraynilay

--4be41995a1213b3197a1af467d08c042df15411fbb988756c653c77497ee
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxVusgAKCRDmj22qf5IG
XI1VAP4iAgTL9fP/5sVBAAYRxIL0vYJIHSSVz5sCXJ8fq7QIvAD/WXD56ZWaBCQI
Of7gew7EDzHEgc/a6Y0oEa+SDMCSJQM=
=sY1v
-----END PGP SIGNATURE-----

--4be41995a1213b3197a1af467d08c042df15411fbb988756c653c77497ee--
