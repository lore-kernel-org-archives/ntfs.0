Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109201;
	b=gaf8AudusuQeByIUbHQfWkdz9gNcm5gJRY+TkT4g83/0m2fE7kST5gvXVrkiM7mcFnfF
	 frYrJFrN2xoPr61xCgTGJYbb0R3SyWVOIqNz4NFIq7+qmbBV1JQaqPtZrJNCH4LJt5VFM
	 kSoOfM/TbdVqz6wgBOCXPF/S2v+/B+UIUa/KOJvriR+W4Ffg2jzVlqbeANMGBWqxNATbZ
	 ihV+MIA3Fuz6vq1wjaqtrKtJEoRv2f6MwPdEgtwk2XcAuhwYID4MfIVeDDznK5nFnh0fx
	 bMCAWEODAzC4V+vnRF1OBXkjehfyzLwMFNZjDs0X77PCphEFjwUKeVrTuLyAjuEyDSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109201;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SU8+DSBTGA2F2hFVvFRzlUNNtzsE31z0QwCyT3Ls/SA=;
	b=vOX0x8uh0cAkACDV5c06lUOykUhP5INqhzoo+RoXiPlP5vpLQUckqcyQaeGezRpn/a4d
	 T4MqVSoGXNpzA5M+h4TzRr4HkZ7BbhI/EnIuRd2Tj1h9uKufy6JKY0udFatw/OQCnQvti
	 ZFhaSpByAju+I6pNN1habsDJDO8w2F8/VbAQ2ZAWvHRD57A7WOal9nusulpesoBOFChgf
	 s03ig1rgcXEZNIpI52ExpgdSlII7F3NW6La+ysh1cpbv/F0kSiGbongeAVkoiD0kb81IL
	 vjV9HY0aCBuPt72Ahcf4x07h4ZDH6L71w2vl2I2Co76ToAhqxWhp0GKE1IJrqXf8yBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAMLbU+K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC2A606A320
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 10:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAMLbU+K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC3F71F000DA;
	Thu, 24 Dec 2026 10:46:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109201;
	bh=SU8+DSBTGA2F2hFVvFRzlUNNtzsE31z0QwCyT3Ls/SA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OAMLbU+KK1esmOCS6uirJ10zMCQZ8qmcXiXVdCu5FAmSN83E4gQb7QSadD8Ze+Uls
	 zxeX1fQHn91EjEsAuANFCZaptyHU23UEhY2KrCIajSCwnS/9FjW30ioYI5XTLi4mUu
	 1h83/Dz7wpHff/2O6esva36VikQB7dDrlmOxxtL+1ohAxMN0FaSlwZkTv7h/1UzYBN
	 LPKZHfoxviSHnWCNDl9SJK+pIjkdkUuYkl8+Ui9KvKQAA7n/f29GL47JhwJJK2Bno5
	 9/q0nqWnibeEN97ty+cgT/146PUGqgOV12n7cFxR8m/NfCDW0xxujXPzS60I3Mx8B3
	 TKQmxU+KwrQ+A==
Message-ID: <sashiko-outbox-287206@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ntfs: validate index entry node flags and VCN bounds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, ntfs@lists.linux.dev
In-Reply-To: <20261224103337.68840-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224103337.68840-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 10:46:40 +0000

> ntfs_index_entries_inconsistent() does not verify that each entry's
> INDEX_ENTRY_NODE flag matches the index header's INDEX_NODE flag.  A
> malformed internal (INDEX_NODE / LARGE_INDEX) index root or index block
> can therefore contain a separator or INDEX_ENTRY_END entry without
> INDEX_ENTRY_NODE, and a leaf block can contain entries with
> INDEX_ENTRY_NODE set.  Paths that assume every entry in an internal
> block carries a child VCN (such as ntfs_ib_cut_tail(),
> ntfs_ih_reparent_end(), and ntfs_index_rm_node()) then read or
> overwrite the trailing 8 bytes of such entries (which may belong to
> the key or entry header) as a VCN.
>=20
> In addition, ntfs_index_entry_inconsistent() checks key and view-index
> data bounds against the full ie->length without accounting for the
> trailing 8-byte VCN when INDEX_ENTRY_NODE is set.  A separator entry
> whose key or data extends into its trailing VCN can have its payload
> corrupted or interpreted as a VCN, and ntfs_ie_dup_novcn() in
> ntfs_ih_takeout() strips sizeof(s64) from the entry length, leaving
> key_length or data_length exceeding the allocated entry buffer.
>=20
> Enforce that every entry's INDEX_ENTRY_NODE flag matches the index
> header's NODE_MASK in ntfs_index_entries_inconsistent() before VCN
> validation and the ntfs_ie_end() break, matching fs/ntfs3's
> index_hdr_check().  Also reserve sizeof(s64) for the trailing VCN in
> ntfs_index_entry_inconsistent() when INDEX_ENTRY_NODE is set so keys
> and view-index data cannot overlap the child VCN.
>=20
> Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
> Suggested-by: Baolin Liu <liubaolin@kylinos.cn>
>=20
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224103337.6884=
0-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
