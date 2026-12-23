Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008327;
	b=asnAM1Ezqy0RpaYgqhnxToAjf0cCZTTYzC0pqy6Il/WOgNi9h6/8oiQharnxWQDbOhfO
	 tIZHLXRz0jMMV4lSFA31/ABEM4eHhkMlxwVARH77GLyxHd1WwFeD1EXurMiH9XS0R7Pcz
	 JEvD1gkPe3g8vFf0ZCBfEqleDs2aXrrR3QzikRfrYJAvVr1got6jv6U/LxXbfo6+Yg0Rd
	 0osKTWxoTjybZbqcheqYLBMh+R7EYaLCtwmpIw2DaKdyzoRvtXmWtDBgQiHvr6BBqebTZ
	 9ggwG1CYCoj/21QitMBHtZ/BwTFCuVb4bjEpKDNbRJMnd3pn5sTmwgUJgXck59dFa2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008327;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1xMh3WfMUV8MlBjEWG4ymJH8zYV/XrIMS0oPdIAeKMI=;
	b=ppAD/upWLemrO19WG56B1cdYtCnbfpuJ6zL+Mh2qRoJ3n/Ci7lvEVa/9iWKfSURsNTUp
	 BtIgGXyQ9ebaROsET1nDgxWPp+zZ2gT150OQaMhW2tEZH9RPf3iC/6GsWvhpTh6kI5O2G
	 qJDZPV7HOfeuPmJUdTMW2HcUmQIHp7zUTiqPXnTKXaCMLmPubordlgxq3cKOMWXsUrUFH
	 o1LKcZJZZHF0kRA/GLQPhodHtvQ5bDR8ruHee/49DvkX+mFtc0VJZSB6thy3uuQVAXpYw
	 41nTl8JzEKWbSEyerK90tyPBjiZnd6UlII2Hoj7tX/LC/KElgscll5pRpkTtRu5v0bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAHOc9hr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6267E606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 06:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAHOc9hr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D55931F000D9;
	Wed, 23 Dec 2026 06:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798008327;
	bh=1xMh3WfMUV8MlBjEWG4ymJH8zYV/XrIMS0oPdIAeKMI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GAHOc9hrbkRAlpjOxZ0wfM6X+x3/M4tmrFJx/7tMpZ8aR6FsO/5sqV6yWZ3c9b1pJ
	 /mysq3n4JLP8y4Tcm2Yw61gi2XXUL73KPdwOGfQfBugUKOJJ5ML/J5ZeFZTGtsCqoO
	 W0xcPOl6iaE8qoVklCMu07vsadi6yULjpR/KFAaU6YrXKlCCyKjM3kY08N1/zsD09R
	 V7q9kPpr6GpcZL4/9IvJbPY1Pwp7lEcXC9d1KqctMqNHSlktXNiq/3j0EmNIfpzes4
	 8WSnmNaKyZT+X78elMT3M43y5wM4id1x88rUlO7wZZNm5fwKwXHG+l8PORHWjW0ll3
	 a5iqOjvtAS7hg==
Message-ID: <sashiko-outbox-285662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] ntfs: update the in-memory sizes under the size
 lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261223063104.1954641-3-zenghongling@kylinos.cn>
References: <20261223063104.1954641-1-zenghongling@kylinos.cn>
 <20261223063104.1954641-3-zenghongling@kylinos.cn>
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
Date: Wed, 23 Dec 2026 06:45:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: missing Fixes trailers on bug-fix commit for unlocked size
  updates
--

commit 3f3ac015784bd029ce0882849568e1d40a4786e0
Author: Hongling Zeng <zenghongling@kylinos.cn>

> ntfs: update the in-memory sizes under the size lock
>
> The runtime mutation paths update data_size, initialized_size and
> allocated_size without size_lock, racing with the readers that use the
> lock to obtain a coherent snapshot.
>
> Protect the shrink and expand tails, make-resident and resident-resize
> paths, insert/collapse range, KEEP_SIZE rollback, preallocation
> trimming, the index root reparent, the compressed size recalculation,
> and the writers in ntfs_attr_set_data_size() and ntfs_new_attr_flags().
> Group assignments that form one logical size-state update into the same
> critical section where possible.
>
> The attribute record updates and the record dirtying stay outside the
> lock; they are serialized by the mft record lock.  The checks that gate a
> few of the stores, such as the bounds of ntfs_attr_set_data_size(), also
> read the fields without the lock: they run under the same record lock,
> which already serializes them against the other writers, so size_lock is
> still only needed to publish the new value to readers.  The inode load,
> creation and eviction paths are unchanged, because the inode is not
> concurrently visible there.  All the paths here are already serialized
> against one another by the inode lock or the relevant MFT record lock;
> size_lock only publishes the result to readers.
>
> LOCKING PROTOCOL:
> - size_lock protects: data_size, initialized_size, allocated_size,
>   itype.compressed.size (allocated size for compressed files)
> - itype.compressed.block_size, block_size_bits, block_clusters are NOT
>   protected by size_lock (reader and writer access patterns confirmed)
>
> Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

[Severity: Low]
This fixes runtime data races on the in-memory size fields.  Should this
include Fixes trailers for the introducing commits?

  Fixes: 495e90fa3348 ("ntfs: update attrib operations")
  Fixes: 301bd410265e ("ntfs: trim the sizes after a short write")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223063104.1954=
641-1-zenghongling@kylinos.cn?part=3D2
