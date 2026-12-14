Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235260;
	b=4vQPU0dsscb88OxtGkTIfoDvFJ3YuCzBThan114sUPZlN7BB+yDNL6+f14HhxWRoVUJe
	 fGEZyUVuFYmUuDxfI1hZ2KUcjXmU0iiL7/+LXhQGmkJoFMVZnurzR9yzvdNNuFzUo795u
	 BqCwVLgh0l83RcpZvuUMOosjh6ThpjEVzSW1RfQz8IHsW/6bcPmZ15Hb0Wwb4hx6zVRh3
	 d7nQKyKId//A46qtpozk+6S7tY03MDaZLXcpfgwfmCPXJopPQz8rDYjs2ZwJj/SsagvZf
	 R9FmrGjh6rLO5350416m+fmk+cTcgk1b+YydpWQI3Rt8mLa9Pn4ueYh1w+hlu9AJQ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235260;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:From:Content-Type:Content-Transfer-Encoding;
	bh=IGv6DSSSuCXHagcbfhZGuDaKrPuFXbsADi7MFY6iG14=;
	b=yICoSKkfRdAEv7ylf7wwKKtkdlY/QiepJAZ/ThvDsPbbzS/ojZWuXACQfUB2p8Bebltm
	 V1t4YFtbyVKmJiq2WAaH/kFu4wxNCT1g2ZJJcG0Eckdqkuke8DHLD0uOY9W4i0KGNHIfj
	 z8Wwh2haqL+tu0NcXysS5+3e6zEM+hDEWJH8LqN0dY0NR2LynnxaX6canoE9Dw22VDVcw
	 BqSF4/xOxKmvEo3Rb+79T4Hag3Ft27I1dvdXwAQ0ila8NbdbQJ9xMfpsjNnf3p+NO5oyW
	 YWOlFn2Wa6u87B/8rAlDotyRtlzUTHZkm2l1oHJboouT0fBp/W5oaYCkxgjfCUi0k/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a74ptLMA;
	arc=none smtp.remote-ip=95.215.58.130
Received: from mta1.migadu.com (out-130.mta1.migadu.com [95.215.58.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606E6606A32C
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 08:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 606E6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a74ptLMA
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=IGv6DSSSuCXHagcbfhZGuDaKrPuFXbsADi7MFY6iG14=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797235257; v=1; x=1797840057;
 b=a74ptLMAaat5OaAEY7u8PHFSiaA8ufDdjax60hgHmAqGhUOj8Wjyj2IQX8cmeLF3DQDuowh/
 1/Oqox3W6YAHvtd3nLfPAY9C3DwpdXf/T7RPZyQrz9iDs9h+UYcMz1xbOUvHit56i4lKW+GGpMs
 YHuxEB+12uprIlXngP/yfaiA=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 6e05cd4f9dcc9214;
	Mon, 14 Dec 2026 08:00:57 +0000
X-Mizu-Trace-ID: 6e05cd4f9dcc9214
X-Migadu-Flow: FLOW_OUT
Message-ID: <2d8b9999-34be-442b-a687-d747f24a9811@linux.dev>
Date: Mon, 14 Dec 2026 16:00:50 +0800
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "ntfs@lists.linux.dev" <ntfs@lists.linux.dev>
From: "baolin.liu@linux.dev" <baolin.liu@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

ntfs+subscribe@lists.linux.dev

