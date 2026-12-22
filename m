Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946560;
	b=1X1ca7m/Aiyl5fZPCSFcvY6BR+YzQTYtlU3n0D+ZQ7vf9uOQ8uOCoYEXvQvjW4J7nqto
	 w75oQ80aYVqJOI6w7nLVVtcdY2ft0+TViHCjPRCSPK8OCFXvC7uX9rWP4fmVQxXwFVxqn
	 hy5lBDj3or40aaEOII+a2biAyMXPRK8X5uSMsuJ+sIM0CxdLMyuTa67gq+KLWzje/XbZ2
	 /LzRc8GzHDfuKvfLfORpfKJ4nZOaJAcDTrE0XJ4bCpYGhXa3hhGSlTpa3qVm/085AukbH
	 MH5RctVUlwG2DTkUXcupVC2ozfCHIYSfgISgigNbc6fXmQStWFVTjthEhZIjgzOS0ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946560;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qJnRGTvJMMLWIBTEUpgDErf36zbysiX4/xOslMaD4fc=;
	b=pcaQ2cjnMaFteMnVoH+n1yjIwPHSjniKy+TZ8gPRCPlnmJ8oXpzmSVuiHfm6DlXAQqnn
	 W4KazBmasNktdiTM2g1FzYyoxy8g7QE9yAw0NG62zQbuQ6MqlORIuSfR+YghM+QYNcVbl
	 bKBXsTFlod3H4c3/KzHZrsTT1jFhBmmxhslQYmiCHQSLZmb73jaoTufwba3matZdlwa8M
	 zJM2t4IT5ruyx3oDbzPP1h8gxRWHMh7/4e4gORSEqhgV5F4W1e6csVMFKUkVaREGbxuEl
	 V9kUTC6h2qNoC1o9lekUOTRcToKsl+Pf/PVCyJVsJRT4pXT+cY3p24+dKzKWmB5fehg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9OyrbSq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA55606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 13:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9OyrbSq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7D21F000D9;
	Tue, 22 Dec 2026 13:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946559;
	bh=qJnRGTvJMMLWIBTEUpgDErf36zbysiX4/xOslMaD4fc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A9OyrbSq2TmZC2ocMPgqhSiMN0lJakJukxYkxewqgQy0JNo31DL+/rFU9U5xoqehd
	 y753qaY7ZS7iS2DpDQFdgvr9L4kN0ZTDAk6LBYz3CAteULjCLiqbeU2Xuq0aJzafEd
	 2IhByRnNOsw77CF1vlXfepdllTl/l7CSvSGGKDsBI35emCi5TEChUGYx9AVFB0/5ll
	 c9xIWQPXmElM1SjcW0qwSoF71jWWlKXz33m9rdW08UmtJxDk7Bb9Ldw8Tnhxljg4a8
	 9385TYKcSSd2LIh+lF7wHSXIyTeZKHoEpLNTn99WaZDlqoU1Ai+aUuLa1+Upqww4w9
	 U0HJdG01KY5Yg==
Message-ID: <sashiko-outbox-284402@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 14/14] ntfs: do not give a small compressed file 4
 GiB of allocated size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-14-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
 <20261222-b4-ntfs-compress-fix-v7-14-f530d07951cd@proton.me>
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
Date: Tue, 22 Dec 2026 13:35:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: Fixes trailer cites wrong introducing commit for
  ntfs_expand_for_write()
--

commit 823e5b2c4444f44da1c8b261f94cb4a293a5232c
Author: Ernest Borowski <ernest.borowski.git@proton.me>

> ntfs: do not give a small compressed file 4 GiB of allocated size
>
> ntfs_expand_for_write() rounds the new size of a compressed file up
> to its compression block. A resident file has no compression unit yet,
> so the block size is zero and round_up() returns 4 GiB. When a write
> makes such a file non-resident, it gets an allocated size of 4 GiB. No
> clusters are lost, since all but the first block is a hole.
>
> Use the unit that the conversion sets.
>
> Reproducer: create a 100 byte file in a compressed directory with
> ntfs-3g and append 700 bytes to it with this driver.
>
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>

[Severity: Low]
Should the Fixes tag cite commit fbd74e665e18 ("ntfs: file extension
before write submission") instead of 495e90fa3348 ("ntfs: update attrib
operations")?

Commit 495e90fa3348 ("ntfs: update attrib operations") added the
round_up() in ntfs_compress_write(), which was guarded by
NInoNonResident(ni) and never ran on resident files.

Commit fbd74e665e18 ("ntfs: file extension before write submission")
introduced ntfs_expand_for_write() ahead of that check.  With Cc:
stable@vger.kernel.org, citing 495e90fa3348 ("ntfs: update attrib
operations") directs stable tracking to kernels without this function.

  Fixes: fbd74e665e18 ("ntfs: file extension before write submission")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-co=
mpress-fix-v7-0-f530d07951cd@proton.me?part=3D14
