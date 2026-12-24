Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130217;
	b=LUHGh3hmCXyKKyn3oSeryMM81wc5Lh/26G42IQp1HSMwbvMAhPiTh/ytVApV3vzjAjP8
	 /F6yLjUmaCzIBxQZDo3Ah7kWQVyiAEdZ8L5PyaNcNpoaV3lFhq/Bm8IgNVD7X1cXy14wO
	 4joqHLQaabGfGFvwRYpIKFOlVUr04V4dM4WZiBB5adhj/9DPzokDv51/ju/iVnO23Lm/l
	 4MD2IRWA5QziXLTJtlX2dMQrwAnKQmzLMdFfbN7gv3SCAxZN60IR30+3in8sXvAasul3s
	 4LNPUsJPU6B0hDWnEeoDYa8dIa+RqkZIxPHAREAbOALAB6E+8wSE5lDZ93Mm3TtjQhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130217;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jwOXf4pKuVEZ5ST1EXalO5uFfXcf8Qeck43Df7VflD8=;
	b=XRR0PWHvPTL797XQxObzDgNZuLFWCU03dj0tVn3cicYLWd7QVBhJSa9LNxHkv7oh6ALW
	 oHLpjm3zlnzMULftq9BmbvZsE4s356a9kItrpjaTHdOC7DM7t7CkYkRNkiAGxYXYDWFiv
	 bU3lJ0pTaIuKHw7+5G/D97nRGnHQvA1wbqNafuSJgjOpLNvtg6R595lxNV5AkSfFcTul+
	 SRdi6h2EMXHbBWsDzZpxJbxO+D5Cv0W/BXh93Q8EBWqoxYW4/hhxXupmYHhQjHzg096b3
	 olg7rsLjYyAmmpSS5FNwV7Avxw8BB/3gF0IANYNITf5xGdVd5FiCf4VdjypWydQTPtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lbYHck/X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F39606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 16:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbYHck/X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 032E91F000D9;
	Thu, 24 Dec 2026 16:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798130217;
	bh=jwOXf4pKuVEZ5ST1EXalO5uFfXcf8Qeck43Df7VflD8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lbYHck/XTZyZRTF77DBbs5/oKwFZuzHVjZ7A//BAeJRha327FQij8qam4af5eJjkp
	 hzujwfdNDeyIyom4T5iRq/WMd+VnnnsXL+B1CAi2IuDJO6Hv9L2Z2qtTyYeMpanUuD
	 ptQ9Hhx/Z0bzj0W+cBnwM+FlClmyqOWpZQo0GwQmpXgve/G2+o4xtXMjGRhDEoao1d
	 ns5qcLdzEfKG/GiTyDexobNeWCHk0FPBASyoQaWbRSj39T+J1JauusZKTUgFA2LSBE
	 T92lYhNd+XXYN/SpIqbgsdrNt9V8evcFcxGndWA88HsXA2VqYXWXyHfJMbA86QuB+O
	 piqe4ievT5N0A==
Message-ID: <sashiko-outbox-287511@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: accept $BadClus:$Bad covering the last partial
 cluster
Reply-To: sashiko-reviews@lists.linux.dev
To: "Baolin Liu" <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261224163013.3317969-1-liubaolin12138@163.com>
References: <20261224163013.3317969-1-liubaolin12138@163.com>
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
Date: Thu, 24 Dec 2026 16:36:56 +0000

> Windows sizes $Bad to the volume in bytes, so on a volume that does not
> end on a cluster boundary $Bad covers one cluster more than nr_clusters,
> with its allocated size rounded up to that cluster.  Since commit
> 8506a8031ebf ("ntfs: validate and reserve bad clusters at mount") such
> a volume is mounted read-only.
>=20
> Accept this layout when the volume does end in a partial cluster, and
> let ntfs_validate_badclus() take the number of clusters $Bad has to
> cover.  Mapped runs are still limited to the volume when the runlist is
> decoded.
>=20
> Fixes: 8506a8031ebf ("ntfs: validate and reserve bad clusters at mount")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/ntfs/DBAP190MB08704041C4667B4CE5B9D4038526A=
@DBAP190MB0870.EURP190.PROD.OUTLOOK.COM/
> Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224163013.3317=
969-1-liubaolin12138@163.com?part=3D1
