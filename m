Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240941;
	b=WNWJnSBWoQ7PDc8ELHKiwvKDrxs3RfPoEboOanbvrIJ2aBQ864FRmXL2QhBHMZhZAPfy
	 e/+tNKbVAPAGd4rYGqMuk7UXOKngIAv6sZKzjWXtCtoPXAEx7Jtrs+qIAuNnY0VSWoalo
	 j5hA9Sq+HZ2bQykbZIpXnh8Jz2GZHh3pKOHwFxiVQpglSapn8njL7rVFUVumsxTVrYjTn
	 Sdl7W+ilrNGjw+dn3PDEMJDfk/6WwyrjDKrTIdF9+k7Gu3gYlOipdRBotWMUxaUjTp+5B
	 hUJIIgdXkEJAZ+DWbBEInJ4NMR+5VeYZMtr22HynuWEk+jUM8GhPo6CyCfYl84AeebA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240941;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tVGijA6PPo+4HamBvOQi7vlTgVhhtH9RPNsx9tdQplg=;
	b=c83UU5H7PpcQTOaryUABznWnj0VNSSXQ0EepFA9wJyqqwfIOvlH2WgMISrz3CtcsI7dK
	 pfdcYYhu05QqNI7f2BmYmiBREGSdmsxBvJPPIL6zHbbdnVwp6y++ho06Ju/5ZLpKkpQjo
	 A5EFfmD6AoOfZpL0N/E8/8DKFiJYWFGrKQGVCGS5Ul9c2XuPn+mpjHHJG9a1QhPkx5uEe
	 +Y9oKZz3Eyeq6KwLDiGMzDVJH1J/8m89xM38k4jtTyO1y789aPlgHYQ3j/uMAIMLOAaKA
	 54d8aAPdwqw6wFeWBVJ9X5uXmvBMZhAjm2Wssm2D/Wnew3yUa3PRHeuMIDC7bgt9K+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avPsSshA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA1A6606A32C
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 09:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avPsSshA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 777F91F01564;
	Mon, 14 Dec 2026 09:35:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240941;
	bh=tVGijA6PPo+4HamBvOQi7vlTgVhhtH9RPNsx9tdQplg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=avPsSshAK7N+b57uAiAaot30jVx+zrGIj+ycREAlzEE05ARPhbQ+rl1m06cvpmVck
	 pAB0yHOhUYjeg+LDeDUxV1KYhjI8rW5K0oA0sGV5pdQoZZ5UPBJXso1rzV9cZ6sxkc
	 R4PE2Rc+o2z3iHJoDzAH3kxUufphEAFEAqW/QaY0MK1krtU+Dk4TQKU7rM+TeJioSs
	 JmyyIBynUEE1N8ZmRYDG4+4RVv2ySmihe+grKyuVZ1aLmSxeCY7zLQJbyVwew/zd1T
	 2+LnDhHyf3e+5PU2Dq/94DhUdPGCs8zrbS2zOi6kW97YC4JhholGzVxePhoqZrAGVp
	 SfpZfhGukLOrQ==
Message-ID: <sashiko-outbox-268191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/9] ntfs: add large folio support for ordinary files
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261214072818.1026045-1-baolin.liu@linux.dev>
References: <20261214072818.1026045-1-baolin.liu@linux.dev>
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
Date: Mon, 14 Dec 2026 09:35:41 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 2-4 and 6-8: no issues found.
- Patch 1 ("ntfs: read compression units without the block devic..."): 1
  potential issue (1 High)
- Patch 5 ("ntfs: keep space for MFT growth during delayed alloc..."): 2
  potential issues (2 High)
- Patch 9 ("ntfs: enable large folios for ordinary files"): 2 potential
  issues (1 High, 1 Low)

Detailed reviews have been sent as separate replies to patches 1, 5, and
9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214072818.1026=
045-1-baolin.liu@linux.dev
