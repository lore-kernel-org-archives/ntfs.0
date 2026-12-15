Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297486;
	b=EA461KKRrt6WScffccKpNWp0IJrB/6OF0b9zRe+ep259JqYK7xM/+hw1cMr40m84Truo
	 EKhQT3ZLUy8AiapD8P2KgVzhOi3Y4Ap5m2dcEySP7jz2s0HYICXdxcGoFT2k0qhayyN8x
	 tgtZYIVGD9h/TdP0O8uihduI5vJsaAsg+f/qjm/yvM5D6Efw18aFyR3q5cUoF9IYyALuh
	 l+FNX0r0Ha4buqyN7pmUIKtT78kNCY2XhcP4L1DM1Dvs3V7UGNFGCqVf03mpsOAsGaPHE
	 65NkF7kk0RU14lsSRqJZmA07o1OubqEDwZAYZaTC2WJvLQguieUYO2RGAUokYdbfwzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297486;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=iwkCOS6Tlh9iNNOg/RYfNn0/oAN5RrvxazcADRDFY4c=;
	b=z4RmxE1hJ032zqFyQV0OsypwSaGoU4vC2W3WTAE3cp22end94oTT0Jn29vdlQzKcw3VM
	 2KKNaauduTZ8wkUqHAnxBu6wf5AOPUrdhodeotMhLt+MnpezqPOYpaV8LrCMPcKxmpLr4
	 xWpgfeD2HGmT08IXfAUKHMAYPdpXQ19gOBGcwB0iAUg91FWXawrGs/VlWdPyfRc3bEAec
	 6VGk6rB5vSvEnICDAEXUuQetiLJHKUp8ZVL/UQAqmqGp14610k7GnTGn9tR0tQcKP8SVT
	 zV6MJeIo9RERy6SBKT1nSwAICZtdhAsuYFhjluWh+yYqME6BYt875HYSc7wVum8mGUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=nnix56md6zh4jjavubu4q34jam.protonmail2 header.b=FCYuuaL8;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6640C606A336
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 01:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6640C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=nnix56md6zh4jjavubu4q34jam.protonmail2 header.b=FCYuuaL8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=nnix56md6zh4jjavubu4q34jam.protonmail2; t=1797297484;
	x=1797556684; bh=iwkCOS6Tlh9iNNOg/RYfNn0/oAN5RrvxazcADRDFY4c=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=FCYuuaL8Ul6SdxG/vEIL9KMqUdRgIWxNS2jtTU2bepzjeWwkQZhiJwA14xwb33H3Z
	 Zp78LeDv5O5TGtBm7yxOAOKpI6VuSp2zku3V4/QVHLOYbLh4U1d+kn2g69hzGHJTu7
	 bug9ua/sAKG/irBN2P/6i10+Cp27VK3uyzGvMxdaXpGOhtJ6aznz3A6QJuOHicckW7
	 XqN0InoMhIQltq8Gump0G52M/oW1PwywROw/wutQPHyWnn5LhJAID5FY3/AeL6fsjE
	 DMPEoqftDD9hyFwqVtw/t9Jv1Km/dGcvdW+zz6zxK5DkJ2TL2nMLR+E/kAslvpvgLz
	 q3YogTb9dlU0A==
Date: Tue, 15 Dec 2026 01:18:00 +0000
To: liubaolin <liubaolin12138@163.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v9 16/18] ntfs: write through the page cache when direct I/O hits a hole
Message-ID: <179729747704.1294763.6544279161872705338.b4-reply@b4>
In-Reply-To: <fe5dbec7-e870-4da8-93a2-7078ee17cc00@163.com>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me> <20261211-b4-ntfs-delalloc-fixes-v9-16-989a44664d2d@proton.me> <fe5dbec7-e870-4da8-93a2-7078ee17cc00@163.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 954200b0c2843fb7553dc4cbc96ec0b6ab2b3d2b
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Baolin,

You are right, the check above returns -EAGAIN for such a write under
the same hold of the lock. v10 returns -ENOTBLK there and has a new
comment.

Thanks,
Ernest

