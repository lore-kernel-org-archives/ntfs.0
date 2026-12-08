Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725869;
	b=Ii5TsdJR9CvKXUMmnjvIPtFYqSYa9xgaYEha0Mjy/g9n3P59u9eOU0hqV4ueT9YIzeCp
	 zVq/AFL+UQF7JlNCN3PIB1mAssCurA5qMgQJZXW037pzI2BxxKp8eoRpO28SGBHxymB8U
	 +MNTadnQu3kr31Sbmg6dGrpAz3xaG/aAnbI7+gqpkS5V0pMdTjsL7J/WPpeTFri6QXtyw
	 GDiV+FXtrUaBiAPUdSB9tTx2gtYvky6K/h+l0y/vJBlO2qlKJGkXQotacNylPqrt978MI
	 F0/EqkBZQmE3NI/RcelccCjINf4Eus67PqZEiQHK4Yt3eX9bGrnnXZMbriZn8QW516A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725869;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=KKnKulRn6TSNMbyKFmS+Fm50TjSDq2AJZznQ/N0aqMs870UYpZz8/VTcYQCFbWP5Xk7y
	 SAdS0CPbp5rIzSltsOEBGgHswqThdDE/kOpeAi11V6TwdYE89Iqgz2L0YABeMo8b3Qu6T
	 +ooCgn33teknhYaK6lOv1WBljjVktWgGOjvvHG4qciM2zzrUSC57pF1LOZGbo9FArkXLp
	 EX8ikVBoj3j1WttDogxeJEzXDAN/zv6lcHzcOONfkjNuzvLuHVAfq8D1mx0vXXyDbeaca
	 psGJe7LXT4DcF3jJ4pDLokmr2Q9ur0JXjkjZ17ss0BShGKzjTvT9PknP/AJy3OiKDHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 855B4606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 10:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 855B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id C7B6E68D09; Tue,  8 Dec 2026 11:31:03 +0100 (CET)
Date: Tue, 8 Dec 2026 11:31:03 +0100
From: Christoph Hellwig <hch@lst.de>
To: ernest.borowski.git@proton.me
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>,
	Christian Brauner <brauner@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v6 02/16] iomap: add a helper to mark a range of a
 folio dirty
Message-ID: <20261208103103.GC3525@lst.de>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me> <20261208-b4-ntfs-delalloc-fixes-v6-2-90dd30989711@proton.me>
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
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-2-90dd30989711@proton.me>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

