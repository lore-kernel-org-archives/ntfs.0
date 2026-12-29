Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531740;
	b=5apm5Vw36u9weT6ngbuQnFJa/QwSriqQZyVDAkvEWax3XcRqRFWd3TItpuMGMbGJZ0JC
	 Z/5DgGNqRoNKK0ZQ9JRrzEmaPTUSaQIUJu1aPW0LIvIIwygRH4OyUvh1MpBTg8te33K2w
	 myBw1EV0HkUHflaFh46b21kB7ONOGh8Xull69s9hPUgf3acXeMBdL318fO+FjU/TaQhc6
	 8DOG2dA+/BeqWfW1f0j4Ku4BviyIhL9E41J5mLnL5hYpEvw3zyZJ+lW8wMB0b6CrSTnkW
	 HUt6RcY2qfXFXeRH3wotZkUrmt3YbCL6IBWNgLykFqfRhuT0v6cr4PwaDso8M5HJNyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531740;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SgVV9LOUsIZ40LOsdSTehgpJIHAAkYYZ8CRM3icl7TA=;
	b=yVcfQPKmrXS7e5DMBlVdgi/FXompSQR/169GN9pobPvVj8Z4zDeJX5+5LMlnszPHLZhW
	 Wdi62kaHdHFcrMQTyKk3NfNrhjJ2gESmmvMVpBf7AOebvRV0AL64n77PfppCZwmqgeZAy
	 mwMYCffTfiyaj7CsFeTkwVD38cmLbQVI8eaTaX3LT/CYHHU1xoOXDqbGZupiWfwKRXz3W
	 WW+ZOmNv2xxd7102XbKHEGT5MDkjr+PhzeCpcJudWkdfGrnEja9RcZ+CYArM7Tztlxu1u
	 umsdCORxt7yqI1Wgkvwj8ab8sMgGTA+tYKm31MKST+kYpt2iNk5zR4a/ADNPfg30RNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0EEfW9L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DFC606A31F
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 08:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0EEfW9L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628CB1F000DA;
	Tue, 29 Dec 2026 08:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798531740;
	bh=SgVV9LOUsIZ40LOsdSTehgpJIHAAkYYZ8CRM3icl7TA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e0EEfW9LcnGDFQL1QTOobsekLGCPkS/cu+8e8b7huw8cdgGphQXViDfL4p+ng10XZ
	 pSiZQtcbmfwPYBqrjPpsi0zcPiIcurQEx14XpYir1HLRWsY8l54RhADSBX+79rYH/c
	 ufPCu6D0AGA7y5NqwipsOKqeS4GOAvev+C+UhZtJuey6WFrRZ5lzLE+gkUm8IR6qXl
	 mxH5TtLHfadHWxFURWljXLj8VxI/ZKQ5xvIroi+yzN5UUDbQhQB+0BZEfkVnrQ2Sw4
	 OgnWEn5TwqW4IMJvNEPqEFwyg8MHxfGuRBGBJiPD1+7e283ke4GNNZaNEEs5vHxi8A
	 nva8BP50vdY8Q==
Message-ID: <sashiko-outbox-291272@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: don't reuse an attribute instance number that
 is still in use
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261229075931.2862473-1-wahidzk0091@gmail.com>
References: <20261229075931.2862473-1-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 08:08:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: ntfs_attr_new_instance() wraps next_attr_instance below
  live instances
--

commit 33a8ccbbd002d4384d08a1620437dd591a8d6847
Author: Wahid Khan <wahidzk0091@gmail.com>

ntfs: don't reuse an attribute instance number that is still in use

This commit adds ntfs_attr_new_instance() to scan an MFT record and skip
attribute instance numbers that are still in use when assigning a new
attribute's instance number.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 6ab27cc1dc786..ab50db6d708fc 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -1651,6 +1651,37 @@ int ntfs_attr_lookup(const __le32 type, const __le=
16 *name,
>  			val, val_len, ctx);
>  }
> =20
> +/*
> + * Instance numbers are 16 bits and wrap, so skip those which another at=
tribute
> + * in this mft record still uses. @new is the attribute being given a nu=
mber.
> + */
> +static __le16 ntfs_attr_new_instance(struct mft_record *m,
> +				     const struct attr_record *new)
> +{
> +	u16 instance =3D le16_to_cpu(m->next_attr_instance);
> +	u8 *end =3D (u8 *)m + le32_to_cpu(m->bytes_in_use);
> +	struct attr_record *a;
> +	u32 len;
> +
> +again:
> +	for (a =3D (void *)m + le16_to_cpu(m->attrs_offset);
> +	     (u8 *)a + offsetofend(struct attr_record, instance) <=3D end &&
> +	     a->type !=3D AT_END;
> +	     a =3D (void *)a + len) {
> +		if (a !=3D new && le16_to_cpu(a->instance) =3D=3D instance) {
> +			instance++;
> +			goto again;
> +		}
> +		/* The records after @new have not been checked by a lookup. */
> +		len =3D le32_to_cpu(a->length);
> +		if (len < offsetofend(struct attr_record, instance) ||
> +		    len > end - (u8 *)a)
> +			break;
> +	}
> +	m->next_attr_instance =3D cpu_to_le16(instance + 1);
> +	return cpu_to_le16(instance);
> +}

[Severity: Medium]
Can setting m->next_attr_instance to instance + 1 break cross-driver
interoperability by leaving next_attr_instance below live attribute
instance numbers on disk?

Once m->next_attr_instance wraps past 0xFFFF to 0, ntfs_attr_new_instance()
skips low occupied instances and writes a small value back while higher live
instances remain in the record.  The in-tree fs/ntfs3 driver assumes all
live attributes have IDs below next_attr_id whenever next_attr_id < 0x7FFF:

fs/ntfs3/record.c:mi_new_attt_id() {
	id =3D rec->next_attr_id;
	free_id =3D le16_to_cpu(id);
	if (free_id < 0x7FFF) {
		rec->next_attr_id =3D cpu_to_le16(free_id + 1);
		return id;
	}
	...
}

If a volume wraps under fs/ntfs and is later mounted and written by
fs/ntfs3, mi_new_attt_id() takes this fast path without scanning and writes
duplicate attribute instance numbers to disk, corrupting the MFT record.
Windows chkdsk also flags records with attr->instance >=3D next_attr_instan=
ce.

Since ntfs_attr_new_instance() already walks the record, wrapping before
0xFFFF (for example at 0x7FFF or 0xFFFE), tracking the maximum live
instance during the walk, and setting m->next_attr_instance to
max(max_instance, instance) + 1 would preserve this on-disk invariant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229075931.2862=
473-1-wahidzk0091@gmail.com?part=3D1
