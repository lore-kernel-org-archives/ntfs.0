Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075663;
	b=uf2jLmBbEw79UGbiDX0Cbe0nNCmK2mXstmsuibM+cSAsM2jArbWZt8ek3Zak7b7s+91E
	 6KtE3nMbnH5pVW9XJ1dOvQHMlqqJDvR6jmy6LZ6ftPjY7SkqXyIxhPUmQdvVUBRctlz4r
	 Spgu29EMcUQRRivHfxgyXdHDhSTrvmbPanTj2qET/rdyxkaA0T9NeIoUaXPW+kEvGd/b+
	 PcD2ZhwQ4TDPaswlBqnZ521fT6a6Xu7B669nmhXUh+Sp0D2PcAhbanyDtx712dUezhi+M
	 nQ4kNUzaAYKrlU6xEuQ/JNSnzZQAM/HWuN7yoxMVzJPDm5C8KkNcnYgHidri2E3HTbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075663;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KBAglEYAwsxmjtpcXiQXO+oz8dYYNaG0lAB0/LpzSaI=;
	b=jCV1DqyT84MAQN3hxUdUIHf+vLTxnaRVQ9TYi5D8Wbw2Bhxi5vzHea64B/qozURZlYep
	 5wectgW2y+5/6wq8xilIc+emUNo10qJ2bK8Cv7iB0GQviGhMSctV4giBD/s2Rv0JSNZpu
	 IVgL/+qPrjy98SAGV+eIHWcPStD4KZn9IDn8QM2uBite7OlXYQc43EISHQQc2QhV40bdL
	 xuNkgfBsTkPWtVW6WzQpZ+cxT2POYZLVQZoZQq5R8UiJOwcE+f/5aDuk95KjJ0btZzZeL
	 QlrxJ0Qck5DYqMeiuvrwCNem+BqeZVvvM2KwVqOHuPdfK32DcW9NWqc/zR5duoqudyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MQ/FvGbj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877AA606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 01:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQ/FvGbj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F4D61F000D9;
	Thu, 24 Dec 2026 01:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075663;
	bh=KBAglEYAwsxmjtpcXiQXO+oz8dYYNaG0lAB0/LpzSaI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=MQ/FvGbjS8p8OHk1PL7unM97pTWvLOYzfIJbE3UH7rVASB6aMU9GcIOYk7NoE41r+
	 9XgzQjqOmgz22NE803ROjfMgTGzPXIjgGAqUqYNtgdvHSwySCM5vzax/koh8jFubG1
	 fkBdeKhW68O5Adm8rGA7FM2fRjrSNwk8VLM9YiaGlD9v8997HdJtn9naA90UpgDTbq
	 lhTr1IPW6UddoeOxCUQqGeoOy+Dxd5ibyg2uRoLQu6eufCr1Bwekssze1kzOxojYSN
	 WkeRK0Pj3yx45AdzsqikkL3Y4h2CU8VrtX6eDD6P/JB9XACwiN9oP7op9OQgAeVSQV
	 wb9irfXzmCk8g==
Message-ID: <sashiko-outbox-286706@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ntfs: validate collation rule of view indexes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, ntfs@lists.linux.dev
In-Reply-To: <20261224011549.58785-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224011549.58785-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 01:27:42 +0000

> The $Reparse and $ObjId view indexes are expected to use
> COLLATION_NTOFS_ULONGS.  A corrupted index root with another collation
> rule makes the lookup path call the collation function with a key whose
> size does not match, leading to a stack-out-of-bounds read in
> ntfs_file_compare_values().
>=20
> Validate that extend_sys view indexes use COLLATION_NTOFS_ULONGS when
> loading the inode, require the MFT_RECORD_IS_VIEW_INDEX flag for the
> $Reparse and $ObjId system files, and reject keys that do not cover the
> file_name_length of the file name attribute in ntfs_collate_file_name().
> Pass the real attribute value length when updating file names in
> ntfs_inode_sync_filename().
>=20
> It is still possible for a crafted $Reparse or $ObjId inode with an
> unnamed $DATA attribute to skip the view index validation when it is
> loaded.  Reject such inodes when opening the view index, validate the
> index root and entries and their collation rule in ntfs_index_lookup()
> and ntfs_read_locked_index_inode(), and reject unsupported index block
> sizes before using them.
>=20
> Fixes: af0db57d4293 ("ntfs: update inode operations")
>=20
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224011549.5878=
5-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
