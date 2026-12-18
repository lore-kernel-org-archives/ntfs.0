Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594954;
	b=mZ0uGiBkocOAdtn8v+owiFIUm2kknilzX+2HXA/2ouTn71mCTZ/9rT/RLjJkZWCRg1V7
	 gJAJra7F0h86zLyuZVL1VPsilmw6qTHw74SdNTTFtKIBlZaTIT7T5LwqbysveKH8BDgxL
	 uUgGudqvYmNRMaXSAoQG8nLwUGauplA4fhP7YuQPh9DHjusmY8DgakOS858SpNKGna+K3
	 sLK5Ilin/tYwIKiyL6Kj0vSWcB2Eathq4NhZ3WE/E6JTlQGJwNZO04k26SWWdwo2G/jUZ
	 eQI+GyakrZEQf+5GvybuVw83u572odavgnF0lfyN8352RygIR5gsVnBQBqIv4o2VyGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O5YGyAJfeKGYG7BJoWJTFgE0lesa/2kVBzjwhh4qSZk=;
	b=HmGnM67aLNoYd4iPKWX+9GtVBFK0VqwRB7SxAvfVqqMlKNpKZFFBrP+OMzjpqTqxtl6q
	 mTSeJ4gcv6WTVG+QqyiLowbQI0EvGAkMa63kQr+AxUSWmu/XUltBOKx48hWavyIPNeZD2
	 77NZTaAMiBk54rZveJCc5BDl0cT0YvumQkId+14E7jiQT7pSKcGOqEeRIPMgjtGKZcj5k
	 NUjcmo3gAt1Ycl7LHwZBNU/92lXNVZHvYSbBHAr8JAlL1jDQjpWc8PKOFfXaY31mweUFU
	 W43+lyfhWwVsN1jKKhkW/C7yPkQTSUV5Z7h/IGKQN0giOKJOZ/gvX6hzlZuxxOjAZsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JTnk22Q/";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2777606A6B3
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 11:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2777606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTnk22Q/
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2dca7d39so2870730eec.0
        for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 03:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594953; x=1798199753; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O5YGyAJfeKGYG7BJoWJTFgE0lesa/2kVBzjwhh4qSZk=;
        b=JTnk22Q/ONMoc9b1eByPaGXMz2RlNpzUfQYY/8vf+uffRBi/t9WlUudCne/h6NXUP8
         EIqbQc94+y76sAz5yQeDLv+e0seybZcD2WxbiC6dKRUeI0Uu790zJcYQRkObWc2zHz+2
         PWJY54rdWrXJUMS+1CFB5Zju6MjklDpuK7QxVAeo8NgJVpZQKN4Px4cOMYfDksUljUOL
         SzoYiOPO1yTH63RtHe1MQUoxO0kYGOUX80u9TtXbCQwEi0f02PJLFDUDRBKGDJ1skamH
         nGDkvGzYaahemkhfa8GDtiKRYMOrZWdf2QE3PqRV4PVYSSv55NaUJasRawd7jpQ5zo2w
         QftQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594953; x=1798199753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O5YGyAJfeKGYG7BJoWJTFgE0lesa/2kVBzjwhh4qSZk=;
        b=yX5eEjNNVGMsXumd/HKwN9qW5OrGu9aqFofPFhPwbjjcTyT8nnwJ3hmiSlkz2ESuaY
         TPYFs18lveZGc2lsd4Ydykt8S1iPb+IskZ2/AorLRy9DVR4dgDiyHtSdhMTFGDZvxGob
         7CQmmpJGJ6W/8VrdqikSnTd237nsnrQh6JkqpKS8NR0oyBj7ZUr86BtKCJDpYwnuaIjM
         JuOCXjL6iLjJeevoHjXBO9qWTmwoR/RblZfsbxA4qAt20baDN4Ba6KAnwJm/DHy7MLm6
         jtoO6VZIMwf1AUrGQZ4F9E8MZ4rwZWUbLcgp9RCufphtWX6PsjFqi6pm3iMl0MSqvxyu
         8H4Q==
X-Forwarded-Encrypted: i=1; AL+hErGqI/N5a9w8r5kFUcwU5/DULp3tojgINJ9BNvBdByC6cq62TiRfdp3GkYULJZJBnO4V+5r7@lists.linux.dev
X-Gm-Message-State: AB4q+uGYNKWP7iTc+HyPJt6uaDtt+SmXzRUJLEJb2IazprTx4A0VtwPV
	w2WDtAVFSxfZHPykP3vd8r4vURAaifftQC8eRgIhru+b5iwO/vyndf6O
X-Gm-Gg: AZFdTZc7e8AOZTTsp6LQLNKK4+w6RR6E/D4IVuPN7Wtv9XjUhsE1wew6DiBVzhcDusH
	lTE35TWHFGZ2mp5gx8uYLa6Sdr4kBhUClvuINcZ8irueIR4qr9mfxbIhHfreVVBcunqJg8Ra2Iw
	KsO2K+BouRipBjCIDZTsYk65c+xhrV1aONgBcUQI/1wdtWTpFiJkRWDPEZIdQXPOQ1SEeDm/Stw
	92NZKsNlH5YA/2lgi+xo103sVR/WD1O98b+CpIz848QSypf2gjvXsKG5MBq+NN/dFODHPckbCn4
	IwYRm4lF8fgjZLyM9nTVF1YkSdHdAo9mfO2AnEvFBQwCHjstmWzJ72hJqcyWutupQmZrgFPIOD5
	QBgBJcVaYCZjPxLzhogveOKcwbOPZDxixTWdChmGUQ9wogoNtBZrvZpkHEhSTdGNdyzoXXNqVfK
	kYXeA0PU0W+IBGzRO+vDFv3Bgp8+xH1eGheVswfocC4CPHaU3qpY2TupOUPbCyVlHVWWzcILwpB
	6c+orwGI3M9KtFcodz3PCPifoQSmlBvo4iNmaogGAuZMUHShiph9i+D1dti7StR31kLPWsQ7z7d
	6PBTyjhKVp+2KpkQqrlr4dEM/eINWnVXS6HtSQ4DM/GTD1/YMAlgd4bsSnsTeG8PtOYOLtCzqMm
	rJXkkSSXKhKYyXVN6KOuzxtZYZ8aepZssGWKdNPsp
X-Received: by 2002:a05:7023:e55:10b0:1b7:89dd:56da with SMTP id a92af1059eb24-1bc094900demr4740681c88.24.1797594952616;
        Fri, 18 Dec 2026 03:55:52 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm25133652c88.6.2026.12.18.03.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:52 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ntfs@lists.linux.dev
Subject: [PATCH] ntfs: remove unused ntfs_pidx_to_cluster()
Date: Fri, 18 Dec 2026 20:55:41 +0900
Message-ID: <20261218115541.390088-1-holyting07@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217145211.213495-1-holyting07@gmail.com>
References: <20261217145211.213495-1-holyting07@gmail.com>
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

ntfs_pidx_to_cluster() has no users left since "ntfs: fix bio sector
and length for unaligned synchronous attribute writes" stopped using it
in ntfs_inode_attr_pwrite().  Remove it.

Suggested-by: Baolin Liu <liubaolin12138@163.com>
Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
 fs/ntfs/ntfs.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/fs/ntfs/ntfs.h b/fs/ntfs/ntfs.h
index f33df98..6de2bdc 100644
--- a/fs/ntfs/ntfs.h
+++ b/fs/ntfs/ntfs.h
@@ -134,13 +134,6 @@ static inline u64 ntfs_mft_no_to_poff(const struct ntfs_volume *vol,
 	return ((u64)mft_no << vol->mft_record_size_bits) & ~PAGE_MASK;
 }
 
-/* Convert folio index to cluster number. */
-static inline u64 ntfs_pidx_to_cluster(const struct ntfs_volume *vol,
-		pgoff_t idx)
-{
-	return ((u64)idx << PAGE_SHIFT) >> vol->cluster_size_bits;
-}
-
 /* Convert cluster number to folio index. */
 static inline pgoff_t ntfs_cluster_to_pidx(const struct ntfs_volume *vol,
 		u64 clu)
-- 
2.52.0.windows.1

