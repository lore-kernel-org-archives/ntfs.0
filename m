Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798747685;
	b=1T8+MntHV3rq8/uWr6TM6vUv5Q/Eb9gRMUsE9RhnUc82Y/+NMe67VHZL9Yxv14OBserH
	 NEiUmUoOXMeaquRwDAZdrCxnU5z3I8rCMb3u6RrcrDgJ5Ej0XTUjuOHlfCfexqh2U5d/R
	 dNmQfhKbJrk1XFZ1UHdS3BmVdmpW2fsSOBojmIptV9fvBSJOY6Yoi+zmW0LoDFnu+dfkT
	 dhRCmO3OjtXIsrdrfNdAUMw/qHZhM/l6Y/9TUd1sEtVKGFEQ6ZmZJvfSCT9+iw8EoFLN6
	 q+CiB5YmHYSOi6YrYNxRp16cSiQlSt+Sm3FvA7OdMlTW22vVzcDvTUhktBuozxWxSOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798747685;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zGy7/Oua/G2MzWVuoZb4zcOqcRQwhpq8aGhnX89Ctzo=;
	b=ssXnaeXid9wYEbMwNJQoXJQp2jaNU/LBY+9qhVy21jLsWg+PdyDhmG+NVIBHE9HegNDS
	 NxWq7k4Fzv6MA/KKwnNLF06s0+O2jgOKTz0psA+Iqd5mP50uvYRuaJ0j2MB6FUoUiCmxA
	 EN4kk3eYhvdlCZ20z9ArWsqiAeX9k/lFKRnS+1vrP+7N++aaYggVWbUFixJYGDjqNMgBi
	 XUUd9o4J0YmT9i5MB9M0C4BTSrjqt2m3SddLdW9o5sud2SpAcfpKN41yBXHbRB0TW4mYz
	 Czq2/1FTdf1a5IIHXceycr7tlC/WVHof/QsEw1yHCZQrmthmC20jGmzuEpp49M6+rlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWvUBiHr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76A4606A31F
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 20:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWvUBiHr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 444FE1F000D0;
	Thu, 31 Dec 2026 20:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798747685;
	bh=zGy7/Oua/G2MzWVuoZb4zcOqcRQwhpq8aGhnX89Ctzo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KWvUBiHryGvGrzxwgy+AQksL+78nVr1ePpd5LnXKbUuvHBkXI1PFFgLbgClgCvS00
	 oWQCg1EmdRD1J+tqSkDVmweHuXwdP9w4B1rIgL43yM4gXhqubDZvo4kCHSKHzMAPNN
	 4Wy/RUJCqtIoMEx5AFVJg60rqfNgHjWrjL+EbY/5JxzorAvx6yECpRKdYeBcEScVPX
	 gwZq3uc7TW62ADG8yfTiUjEaKYLUoq8/fFy4lpdwQgRj1ivnf2vfRXawCZY7ofveH7
	 TaAF4RF5vgjevhljJJve4ECUZbjC57kNRO3/kxKCMUcFsmlmn6ie/g1q3aP92kneR6
	 ZNERxMJLynyYg==
Message-ID: <sashiko-outbox-294239@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 0/9] ntfs: keep allocations under mrec_lock out of
 filesystem reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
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
Date: Thu, 31 Dec 2026 20:08:04 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1-4 and 6-8: no issues found.
- Patch 5 ("ntfs: do not hold mrec_lock while readdir returns names"): 1
  potential issue (1 Medium)
- Patch 9 ("ntfs: stop readdir in an index that is not a tree"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 5 and 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-ntfs-metad=
ata-folio-nofs-v8-0-03cc4734122a@proton.me
