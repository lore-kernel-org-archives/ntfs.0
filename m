Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008500;
	b=iuF1+pdOUKbERuZ82jcA0lL6sSwOsfYcAwPbPPtBYzYFDQDfrMqmIwwQRDVjRoxSs2tC
	 /MWjJ78ergp5GGp8G+aDF2SijnlGKkkW8ogMiK+6Gyrje8F3Bms3s+6qRzd9WcyozJ2ps
	 hc1+PI/08nBd8xFUzxqUvSfaU9ZvozJhoJ+uwfDkLzqSbb5T0IhsISTxB+qiOo2sTtR7e
	 oLNM1yKJ3HaVyNJd73GDJLmZa0JGClbjFhKUFdlK3DAqNsBSAQZH08nOLEyJf3J8cOGtx
	 JuXj1W32kVOsN7iXDcjM+3wjZXxuhX82ZZ94YVv59HOADhwT5Lf3XIeEv4fKQ7aQCnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=79ZBIt47tHE1V7AVhxhaTsc28w+fgtVUWYTbOn/sIbM=;
	b=ncBmMps1Npd72y0A4SrpsDbPdIi60JQWcsshGPU6RRG1ZX/07JMxIXWfdo7sRqSKsDIZ
	 X2mZo8Dn8Hmus8yYkyiRKvdHHMQLrqimS8bi9JEm1YklmBATWf6YWGd7KRUX6auQrLvpX
	 SbUJPLWVCsNsP4/7EckMRyEWOul1xOVFLqQM6s+oDpsxJueAdp20Au3kCz8m8JHnJMP46
	 ZlrGWfE5okvUzeCOVl9jC1lyyB41DIV2zo9AfkWEUsTpJma9S9qZCyH+MbxYcDQBZKM1J
	 OLittj4DZk1pucxbCxZRBAU9kLCPHMuZXjGPJviJS2cDl0rqypQigKBWlY+teMWs4QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Vu9mF/BB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0195606A333
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 06:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vu9mF/BB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F62A1F000DA;
	Wed, 23 Dec 2026 06:48:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798008499;
	bh=79ZBIt47tHE1V7AVhxhaTsc28w+fgtVUWYTbOn/sIbM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vu9mF/BBbZM4tLtDnG6AW+S3uetCwKN3PtP2aqr1XUTS2n+TepGIzyHKK6fav4hv/
	 0f/VbDvFayJI9dFvioAmp0Hfa9xNJo2qHgRbS5+L9mDjwbZ9xTEc37idgAZYPNs6qI
	 V+fTKYif81xllPbt+BwLL4U39Rni12EMGCt9UQ9ejUUq67T/RG7DUfrdkrokdMV3ca
	 +tZADAtEA8gag97qH59ccSjoTOObiwdmbJ7OA+AT+3aWXK93CGnernRPBuSROY9NdJ
	 h+KFB0qBoy4riKXXT0WWUd8aqjj1/hpbVGQF8P0L/RNisgtxaRSDBVTid7XEaGA0ry
	 2tWO9cdOR+nZw==
Message-ID: <sashiko-outbox-285664@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/5] ntfs: publish the in-memory sizes under size_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261223063104.1954641-1-zenghongling@kylinos.cn>
References: <20261223063104.1954641-1-zenghongling@kylinos.cn>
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
Date: Wed, 23 Dec 2026 06:48:19 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 3 and 4: no issues found.
- Patch 1 ("ntfs: read initialized_size under size_lock in the i..."): 1
  potential issue (1 Medium)
- Patch 2 ("ntfs: update the in-memory sizes under the size lock"): 1
  potential issue (1 Low)
- Patch 5 ("ntfs: factor the size trim out of ntfs_write_rollback()"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1, 2, and
5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223063104.1954=
641-1-zenghongling@kylinos.cn
