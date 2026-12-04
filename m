Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376920;
	b=sc6YU91nr8fuCA0WcE9TT4lZkMCP7LQeCo+itYzvhgqt6hGEqe1CxBfRVCVdBXWgZfu4
	 w/tZCTgRU11DVt9GRBIMnfaoXi4wnoFAKlONMdaIjiJBXDZ5r4GlJK23ArQoklUY5Qw1G
	 jOA/OucPePnSsD3eN0j0+ODUONwns6+2EcwWeyiyb/sD8DCL1KSfTf59NVT6jhrVEsjiv
	 /KkSkHG1CBNkL3o8JCzrKqUJBWEJd5ztqT3J71sPR4mUAXtbfKjhZ5Y2DvA59Id0i1m1T
	 6AxZZ09SkNlB0VUNreUKTKoYvOQ1x3UmW61S6f9UNzMSyCHar6/Laxl6MqInX4pikdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376920;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=6V5f5pIvZgX1vSFRpK+an0gsGa7kExu3cHyXhOtrpR4=;
	b=wXHzXrQ1gnVZ6QAbwJ/Mj8prxkwjo9ucobZc6qvCgaKMD2z30IBVHdjAQHPTO6Xewo5s
	 y07HwPoceXr6qXI5BpggTet1M8o1/ybOkreTlNJdKEnu6w/9kN4QCvOeZDWY1iGPteHbS
	 T6NebbRq3egYNg9yuy0WMEv/7TWiNMCLofJw4nOEWdKLxFUVatLwX2HZ+c8um1kkisIGT
	 mit5DFljPxHE2QKw9Nf4BboArxKVk6OFKa49EsOxLCM/ap4haTdzvIPVQYOAmn3OIgW39
	 5cNX6wfRWyz4lGWtZMFceevswtL82cE8SDWLlXHjtgvNV8cq1tkwwkLIceI2x9vePpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238DA606A322
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 09:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 238DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 12D6D68B05; Fri,  4 Dec 2026 10:35:15 +0100 (CET)
Date: Fri, 4 Dec 2026 10:35:14 +0100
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
Message-ID: <20261204093514.GA22717@lst.de>
References: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me>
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
In-Reply-To: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me>
User-Agent: Mutt/1.5.17 (2007-11-01)

Can you please point tot a git tree for review?  I can't get this
applied against either master or linux-next.

