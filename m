Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376951;
	b=BhggKuN34LYtZctjBLDBKv8qg+85mHe07IpsfQQ+nv8nhOhOAcVIKJIWlew+fCSf3Wer
	 YQF4zYRvvhwkACTiyT6OuF/5oFcJdodvSlHM4EqJQ1GeYoUuCukHagUlwkvGtGBdGsRz+
	 XI0jwZH9RsrX52kF6mj76tgZUA1waYlU0qbFAwGJ8sgB5mkeYh2CZ2F5klOaUoISFjBEB
	 rHSxLfX4x1Mh1L2GSexEhwU+s0d9tweouFSwCngdegRxFRVg2TAIVrcseWI9zeJ9KynBr
	 j58vdzcpyYtU+ndWof9+hU7gTDlQVbV/Rhb/wCDAsWLnydXmHJPLLEVLTfCy3phW0WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376951;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=MDnM2Wo8YQdPPUVEOKLmqXhD3AzFbqhfCfaA6DjeOFk=;
	b=WYK80VKI8abPF8SXcj81nRX6IOZzoEkSS4mORVlccanUh0H6ZtQ913wVjBFYQYS8v9JO
	 J+Q4tXDfcccoJh0yTXgwuTWYiOm5/QcQdRBNXISiTfMv8sd/cgfEb6HujITQO5tWimqeL
	 fUhleGUk7KjH4ibWc6EmoViiDHJ3xTndnzATbxWknuUX1wl4RCE9/8M3DxE4zXDwlsKDq
	 9t/H18Y+jNFDjMVECgJ96BsIq9AC8EWSGbfy3qgrN9uqEWQ+tjGh9y36SZdSf1hizT0FM
	 N2M5n6Jbulzq9XrrG8xfVJ0t4E1VgK9Seax5dLMKZTOgFKPhZsyx67L4ixfxkgj/PWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22F8606A322
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 09:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B22F8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 4F5E068B05; Fri,  4 Dec 2026 10:35:47 +0100 (CET)
Date: Fri, 4 Dec 2026 10:35:47 +0100
From: Christoph Hellwig <hch@lst.de>
To: ernest.borowski.git@proton.me
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>,
	Christian Brauner <brauner@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v3 00/11] ntfs: delayed allocation accounting and stale
 data fixes, part 1
Message-ID: <20261204093547.GB22717@lst.de>
References: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me> <20261204093514.GA22717@lst.de>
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
In-Reply-To: <20261204093514.GA22717@lst.de>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Fri, Dec 04, 2026 at 10:35:14AM +0100, Christoph Hellwig wrote:
> Can you please point tot a git tree for review?  I can't get this
> applied against either master or linux-next.

and this was meant to reply to v4, sorry.
