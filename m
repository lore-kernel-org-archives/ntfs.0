Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923157;
	b=rvv+zdy5JH0hyM5BLXKLnZzlZUlhIltieSM1bxHFkXrPbf3CTrJQyxj4tbaVFc1xqbJT
	 ETHb4AUhAo639qs03WarGmW1J+9lGGaXgQEwd7HQaCQdnX0F9qU75OLdCzYIGLttsf0Ex
	 cC6NeIfIoHUFvMbhotMHgaQuhTL+XXsoz4EHWN+6+vPHbWye/CbXSoMl8Yv3ZXB5P2SNN
	 CzqLuGPX2GMsfrRDuFA913KssMqYMtIRExSpTPIa24vBb3EEqma0uEdkWs6IhH0SrixFl
	 oFdtM73pO6hQDv5OfePWA/LA/M9RJwJoGQpLgv15MR/LtZtHEfWqlR6NIT6+Ret6o6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923157;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ZXHGgOEUOEyBoNfXCUhLQPml0CVD+lyoX8Jiypmj/yA=;
	b=BYVmDKtrOrXJtrTHtVsDcTMXQEQfBNlOoT12xmMgJDSKxDrxfRKlL9LfBh8+De65lz/t
	 f+78Fur1AQyQ0RRSDQBBwnd4MJtFvehm6IYe8IZsTwq9gr/iZ4/7ImmMnCfx2KUuo0NDX
	 V2BSP9le/1E21WI4LBJNMoouxU+SAzWXi/zdzBfFGG+KJ+Lheq9jiEHOUAfXF+0Q5kBAl
	 ka1b2ehkjxXtJhvk6RWnbwFCmdb+hspUqWi6zHEWLGyIcakF5hPrFUGe/fiuV8SycOD3j
	 mzQ4mWn+lIAhwi2LDCE7378jSoGbz110rsnlGvD+6eqEMg8ajPcebVmA6MjXjJJ0Pfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760B6606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 07:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 760B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 0B54868D1C; Tue, 22 Dec 2026 08:05:54 +0100 (CET)
Date: Tue, 22 Dec 2026 08:05:53 +0100
From: Christoph Hellwig <hch@lst.de>
To: ernest.borowski.git@proton.me
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>,
	Christian Brauner <brauner@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v13 02/22] iomap: add a helper to mark a range of a
 folio dirty
Message-ID: <20261222070553.GC7845@lst.de>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me> <20261222-b4-ntfs-delalloc-fixes-v13-2-6c1c5ef47a43@proton.me>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-2-6c1c5ef47a43@proton.me>
User-Agent: Mutt/1.5.17 (2007-11-01)

Sashiko had a comment about PG_reclaim.  This is not my area, but if
you disagree with it, please get that disagreement confirmed by the
MM reclaim folks.

