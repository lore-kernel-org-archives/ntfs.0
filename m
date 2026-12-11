Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029587;
	b=Q12ozaGwLhpw9yJFbrCo2TloumZfWf/fJlaW6QEI+li2yT17A0fpr8bpAEqx3mC8VhO8
	 T+IW0W1wKVIXWS8Tp84ZXyIMjHvl6yljOoYySxE3oeJb9y0nm5XG9MDYiL/QmWNpw4/N0
	 fyrv2JCKNF+wcME0WOVyzdnbUTAHkoL3r+8IeBGxwXWKHlX6YXzAc9C+lHH5KNP+JShs5
	 /c90PIizj/HmBZhm236DGwSK2hq9527wKMOkIqobaiBqJSVONk1exxSXqs/NlVS20LyDy
	 Qa7hFucgkQhjBNNMHaHewbXxVDZ/HFr0y53pFpL2vVqNkKEWO1oCEuTWkpDfClNga2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029587;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4LptJPyI7kn98OXLuk5XSGninVplfojF88D6g/RKu5w=;
	b=RpxGv+FE787HMaUOz1ItgWbzHbbAD/w0RHHxLRPKR5niSoeIs+Gkiv0V3kVZXdn2c3/P
	 +qsN3UpU92tyP4xn5QwfHazqrKtcAzYjUp/xij+jzPv1d5QIjf4EYLSLFKrqFY6orjI4y
	 QOG3Y87SdjX/8gTlurwl/kdUlze1Dn7HSTwkN2t6mzokHbOGsutuGVt+iVssEpDIOUli8
	 CpwBrwnYLx5iSFLLAek/eEo/hBdJD53NfSv/cKg3zh6yTzBONedolISWofqh6fFQqmxci
	 Ddo2Fb5W77MqFD7q1hblVppWn+DXwwwmR7Y6M6bqbclwpZ77S4XKSZFjW2Dl+0AQQIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgpOhwHd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5813606A31A
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 22:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgpOhwHd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 232381F01563;
	Fri, 11 Dec 2026 22:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029587;
	bh=4LptJPyI7kn98OXLuk5XSGninVplfojF88D6g/RKu5w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NgpOhwHdpRAnCCEl/yHKV+aSFnGfZjLkx1vUlOK80PDSFeEeNeCf2mjS3j/KxPSKg
	 x3EL9CrrPCcZEq4WapUCP5Wd7GirwW3998tttH0gkUqR137cW0tkXN2/Z4pfpB2jFP
	 06d4/8YWUYgp9vipUgOZLbpO4pMgOGsov620uP2wfEMZ71aFdwgcFtESYTO4Kp8NDI
	 mXGWLfeBESwBmCv2cnHjj7wDIkKUa86bvAqCfl5dt+H7V0GFTWfmzhX293wYaV2yjm
	 3kHilpKgMPl9ybFX9FkOK7x1VgOcJ7saGPnje7+X+HCGcHEm0EJ4AFt5FDOyYbS1U/
	 /dR5EgTJVJLPg==
Message-ID: <sashiko-outbox-264704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] ntfs: keep the old compression block until the
 new one is in place
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-compress-fix-v3-5-bb0a356aa6e2@proton.me>
References: <20261211-b4-ntfs-compress-fix-v3-0-bb0a356aa6e2@proton.me>
 <20261211-b4-ntfs-compress-fix-v3-5-bb0a356aa6e2@proton.me>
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
Date: Fri, 11 Dec 2026 22:53:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] ntfs: missing mrec_lock in ntfs_attr_replace_clusters() and
  ntfs_write_cb()
--

commit 33d66bf80bc025001b0448cdafd6f8a3a318ca3b
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: keep the old compression block until the new one is in place

This commit adds ntfs_attr_replace_clusters() to replace a compression
block's runs and update its mapping pairs under one hold of the runlist
lock before freeing the old clusters, and switches ntfs_write_cb() to
use it.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 607caca193a57..f5e816bb85438 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -6064,6 +6064,100 @@ int ntfs_non_resident_attr_collapse_range(struct =
ntfs_inode *ni, s64 start_vcn,
>  	return ret;
>  }
> =20

[ ... ]

> +int ntfs_attr_replace_clusters(struct ntfs_inode *ni, s64 vcn, s64 len,
> +			       struct runlist_element *new_rl, bool *keep_new)
> +{
> +	struct ntfs_volume *vol =3D ni->vol;
> +	struct runlist_element *old_rl, *punch_rl =3D NULL, *rl;
> +	size_t old_count, new_count;
> +	bool mp_changed =3D false;
> +	int err;
> +
> +	if (keep_new)
> +		*keep_new =3D false;
> +	down_write(&ni->runlist.lock);
> +	err =3D ntfs_attr_map_whole_runlist(ni);

[ ... ]

> +	mp_changed =3D true;
> +	err =3D ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
> +	if (err)
> +		goto restore;

[Severity: Critical]
Does ntfs_attr_replace_clusters() need base_ni->mrec_lock held before
calling ntfs_attr_map_whole_runlist() and
ntfs_attr_update_mapping_pairs_locked()?

ntfs_attr_replace_clusters() only takes ni->runlist.lock, and
ntfs_write_cb() does not hold ni->mrec_lock (ntfs_compress_write() takes
it after ntfs_write_cb() returns).  Modifying the MFT record and freeing
base_ni->attr_list in ntfs_attrlist_entry_add() then runs unlocked.

Paths such as ntfs_getxattr() and __ntfs_write_inode() do not take
inode_lock() or ni->runlist.lock and rely solely on base_ni->mrec_lock to
serialize access to ni->mrec, ni->folio, and base_ni->attr_list:

CPU0                                CPU1
ntfs_write_cb()                     ntfs_getxattr()
  ntfs_attr_replace_clusters()        mutex_lock(&ni->mrec_lock)
    down_write(&ni->runlist.lock)     ntfs_get_ea()
    ...                                 ...
    ntfs_attr_update_mapping_pairs_locked()
                                        ntfs_external_attr_find()
                                          al_start =3D base_ni->attr_list
      ntfs_attrlist_entry_add()
        kvfree(old_al)
                                          dereferences al_start
                                            <-- use-after-free

Concurrent __ntfs_write_inode() can also race with map_mft_record() on
ni->folio or flush a torn MFT record or half-updated mapping pairs
pointing to new_rl right before the restore path runs and ntfs_write_cb()
frees those clusters.

Acquiring base_ni->mrec_lock before down_write(&ni->runlist.lock) in
ntfs_attr_replace_clusters() (or asserting and taking it in callers, as
ntfs_punch_hole() does) would serialize these updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-co=
mpress-fix-v3-0-bb0a356aa6e2@proton.me?part=3D5
