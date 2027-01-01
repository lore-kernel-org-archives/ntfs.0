Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818600;
	b=MVxlxFwp9/CSTGz0IH4PtYmO/5HIlcLh8xFam2YBcnlSxE/m2njYQKn5OAWmTrXfUQyJ
	 nIeIYnpxfmyKo4z8UrWRjICI5kypMjm9OojfmIs6iw5odP6Es/sfflkHAekdfLw664jN5
	 182Es9S7s+3y4PrkVscQiDqgy7rNJLzr80sIPtc3hHAAuFHUkPkXuCBECkK5eZN0NCeui
	 N1W5+nnZbE0prZ8Jo/XYwGjbn0AuJ1ox+bN1Iz4oOE7YWU1V962agRVZ/Cy9wSvVc0yyN
	 gbOe7E7OydcvFixUQXeIPAjf9ffYeIBcSOpBvVBwIYubKSDoW/WDgReVEI5GuSnZgNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818600;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=1c7AYTLop4HequyKP4lADGHWfN9CuD/Wg/YvLv5ANxM=;
	b=M2mEqwZ5SYe5xZsJWsE6wBSb3cs6K67Q1lnGuE6wA5nrXAEZOCEGQgyGozEVC+M72EUW
	 HHIBS2/v+dSOOpC5g6gjzlTtwLHjbxOqr8Yz8StkuY2w2LbuTVBid1gsk1vz3ZyYiLYl0
	 WZy/tH5qdl/M57R4hKAei/XW30skBTduW2pFjX6vlsDV7teN4jPgSIC02IJcQQRSk1dW0
	 qJoB3pCi6ueKwRfCdTsXMPVIbVZOw8DcUb6Tvnq9Pq/Do0H9QrQiZ3JM5a71GuqZb6b+T
	 M04dAZF3m/q17Sv4mOowlwJU7V43xVdbGLobwM0pIgiuN3RY/mmKWz6s1NbnU5R1O6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cuc.edu.cn;
	spf=pass smtp.mailfrom=cuc.edu.cn;
	dkim=pass header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=Q3Whyy1A;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E392606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 15:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E392606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=Q3Whyy1A
Received: from zyh-syzfuzzing.b903.lab (unknown [36.112.162.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72f56db45;
	Fri, 1 Jan 2027 23:49:53 +0800 (GMT+08:00)
From: Yihuai Zhang <ptilopsis@cuc.edu.cn>
To: Baolin Liu <liubaolin12138@163.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yihuai Zhang <ptilopsis@cuc.edu.cn>
Subject: Re: [PATCH] ntfs: fix recursive locking and self-deadlock in named stream paths
Date: Fri,  1 Jan 2027 15:49:53 +0000
Message-Id: <20270101154953.1074010-1-ptilopsis@cuc.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <f9410958-427f-4ca9-af61-90d31bc17f45@163.com>
References: <20270101123927.901984-1-ptilopsis@cuc.edu.cn> <f9410958-427f-4ca9-af61-90d31bc17f45@163.com>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2d1f17b6803a2kunm36a6642eb4f1a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSB8ZVkwZHkxKQkMeTUMfGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlITVVKSklVSk1JVUlJTllXWRYaDxIVHRRZQVlPS0hVSktISk
	5MSVVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=Q3Whyy1AhJV7BeoAT8lZOgpKNnNSdBjCX/SLRPs++p1fwgf866i6Mz+SuMLbs6OGzpzuZ4XtNgRQ1JPvru+h1mm3/11k+3tlGCS4KwZbqki+4LQREGrKv3lknStV6y3kOsO/90DHaoG785c0Mnt/3NfW1GWv4LFHOZzW8b8MbkI=; s=default; c=relaxed/relaxed; d=cuc.edu.cn; v=1;
	bh=1c7AYTLop4HequyKP4lADGHWfN9CuD/Wg/YvLv5ANxM=;
	h=date:mime-version:subject:message-id:from;

On Fri, Jan 01, 2027 at 10:56:59PM +0800, Baolin Liu wrote:
> Hi Yihuai,
>     Both problems are already fixed on ntfs-next, by Namjae's "ntfs:
> lock named streams and base inodes in rename order" (8f2594c03330,
> merged today).  It takes the base's mrec_lock here instead of the
> inode lock, which removes the lockdep warning, and open("d/.:s",
> O_CREAT), open("d/..:s") and open(".:s") return -ENOENT at once on
> 8f2594c03330, so the self-deadlock is gone as well; I checked both,
> with no lockdep warning.  The patch therefore no longer applies on
> ntfs-next.
>     The -EINVAL for "." and ".." is still worth having:
> Windows refuses those two as stream bases as well, and today they fail
> with -ENOENT from the lookup, which reads as a missing file.  The
> check on the MFT reference is not needed,
> ntfs_stream_lookup_inode_by_name() already returns an error when the
> entry resolves to the directory itself.
>     Could you send the check in ntfs_stream_path_parse() on its own, as
> a separate patch?

Hi Baolin,

Thanks for testing against ntfs-next and pointing out commit
8f2594c03330 ("ntfs: lock named streams and base inodes in rename
order"). Glad to hear both the lockdep warning and the self-deadlock are
already resolved there.

Agreed on rejecting "." and ".." directly in ntfs_stream_path_parse()
with -EINVAL rather than failing later with -ENOENT. I will send that
check out separately based on ntfs-next.

Thanks,
Yihuai
