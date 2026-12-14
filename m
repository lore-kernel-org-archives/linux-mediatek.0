Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F6E60A260F
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 11:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NGDjBv/M;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VCEht0o4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NlJKZItw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xe7zcrGrS9oUDZwvIaw/idxb/vwfBUzXksw54xHsjtA=; b=NGDjBv/Mr52r2Z
	RqLUAztk4vVbb5AclFI93Xnm88mX3I4VJoCIf+Q3etOHpNCNfZ3uowE7xxSyqUz0WX0UsyK7+qBEd
	WQCVavijCVlARNrLl3ooNB8cB6KHhmpUcO1Zo7T6ADr4FlAJ6GpkHzLmPcdwSXZn4oQNSeVleNIil
	TG8zbBJ5Ys6AaXpyfW5Lre+MgIy1RBFRCmoNRfVqISCy8MbbG0dEwIseOvfRqzPJpWpbaTPDUR7UR
	TdV/hCCIg8QhonV6MEvLIzIL3ZwtGUuSBsva2l1Ofhk5BkPRoOHdCNjVIoGHRPr+ETf8QuCfa++rK
	vjzjM0l5wF2sLZLs24LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd44n-00000007Jc1-2Gqg;
	Mon, 14 Dec 2026 11:18:41 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd44k-00000007JYU-3rFF
	for linux-mediatek@lists.infradead.org;
	Mon, 14 Dec 2026 11:18:40 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHLsc3927305
	for <linux-mediatek@lists.infradead.org>; Mon, 14 Dec 2026 11:18:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xe7zcrGrS9oUDZwvIaw/idxb/vwfBUzXksw54xHsjtA=; b=VCEht0o489qpthQg
	7SRqOYhdfoX8WlqUQ+Z5707v6qG8CxEXwVrephpRcuBhP6JniEPnLZq1zCF1XXPl
	W9+giiyrjAqYYavQMeES/rXgAFAaLwXLL41d+Li5WuL69sH0ODTY36PGaP08wKJb
	cIeS+bU/QDKrfQwqq0PIAVlsyrS8qOj6gxXpUvi+ro5aDwKSAk37tnXIthE1BJoT
	kxo2lpcT1qBAS9huJnry7AhMCgZrY5O7jc6Hv62tSoCQ0rsmMS7ZcJgyiC7z/XaQ
	MW2uW1xCoq3CS+wt8FpDHuwX70JTovn5OsoNFe9U0gkwCg8C6zqKtZmQV5DYo5HN
	O+magQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcg821-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Mon, 14 Dec 2026 11:18:37 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db196d1845so2851505137.3
        for <linux-mediatek@lists.infradead.org>; Mon, 14 Dec 2026 03:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247116; x=1797851916; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xe7zcrGrS9oUDZwvIaw/idxb/vwfBUzXksw54xHsjtA=;
        b=NlJKZItw7waKyor9VNl7Yaoz68hEHoBicd5na29C6PmXRgtqrbXHfjx049YlWT4DX4
         mbGHq5B5xIZ01o6JEInoxQ1XyffZws9Zsdv+1rP/n6PIz7QYODj/LvBnDAvmZDbGycwx
         2AT5p6ZkuRNIwWoJ/+0fS7lf/DW37t8vL++HHXkEIriIuuvzi7S2Oy2EzRxOOnrBA+3J
         C5rHBVFNvaa/fqx1HLAZqli6AWQty6Vn2bU7jB6Iwb72N1V7GWZ5xiliRi6/keuHgSXp
         WMPSj4u/UwNocGjZ4FvesDhDof+s829oEsT7sSYj9We5Cjm/ZUjTsl2rSttmAg+gh3zz
         EUww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247116; x=1797851916;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xe7zcrGrS9oUDZwvIaw/idxb/vwfBUzXksw54xHsjtA=;
        b=l4m5fyjdS4JfkVF+RxvFPXNh9LPSig2xsqdYI78dDfWtqTAH/6j8dHeeFlfHDc6s7T
         INtmPxNCKLa6PxdbYoHCqrYTOlhI9FxUOrIEoHParjAK9tOMT58x40VZYxmg8r0faRSZ
         T6Jv8tmn5NlGA/C7nMA4cwsi6GCUd9xW6k+0KVE8osLVD9vWSS/qvnX/qyq6cEoIerYp
         J/kYMj5xwQcGgZTbq9h5lXi1e+eAAchmDcXujFw0n28Z8Sihky2iSlQ+WM7xrkKdUMfv
         aUIUhPTk+Na7qiR7YNSMZAihEsrESJ8YPY66/76sdsnXiX3CFL4tTwRQzFm4U0W9m5Ux
         Wk0g==
X-Forwarded-Encrypted: i=1; AL+hErHXmsmt9/Oryf2Pbi/2svlLRCe1KnaNU0XqwP6RWotzHOP9xN7Z+hPvjUIGSJphk+qUQgL5rku3hhuJVM/YNg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGqZJcMFtLKPW1gz/Ws0T8vXQDaGd5pOH0VPy4EYqhArpSBQd1p
	iTFGHysudJXb80oAzpg2VJZ68f2lJIC1XiX2FiW29dUCl0I2LLO96b4iD+tRnXX+WuTQuhMvHH8
	0e33U4kFiKbFWVEKdRCrE7ssjV0AAm9EDzz/vYkr2TYlmKtf0Q7KDP4GS3wUWceZh6nwQ+oY8Wl
	U=
X-Gm-Gg: AZFdTZdqvV1Gyuu/j6BmqxhRIzitWqGTvS3e8EZ3HZzuLWAgyeIKQNFAPrnBk/IDa4n
	EijshGWOCf8qiPjMuGWrjxej7UihX+g0kbKiX4Gtdt03V0DIcRoyYRV8mWWWi0b9QC/3OGKupBe
	8twVS6bDuZUbVk+I2RP+ozfrRJUkEFOt6u7Z+TZtleY5GmMJy1gJYQ8lT9z1gmVM6vK1mkxnK/F
	gCBryn4lKXFOwaGsBcaatE7DQ4hN8ic6cYUSZ9Kz6eY7kGi42BRBJloM3foiIz37/buw6Tdx5k7
	StAu/6CopYSZgB6fRcR+mo+WTqM1dssoNstNk59SfJ9tOZRx96LhuaHmim1fjyW8aGjxlcaE17l
	UFoQ5/kpRPKYE0NXkKlYbl2BjjPgazbvx51+SFE1Q0G5kbyMJW6qxdD9YgL4yjXeztxnIzAZNPH
	q2aPuWx3ya
X-Received: by 2002:a05:6102:e09:b0:7c1:62d2:e18a with SMTP id ada2fe7eead31-7db8e1a2320mr3401695137.16.1797247116443;
        Mon, 14 Dec 2026 03:18:36 -0800 (PST)
X-Received: by 2002:a05:6102:e09:b0:7c1:62d2:e18a with SMTP id ada2fe7eead31-7db8e1a2320mr3401664137.16.1797247115709;
        Mon, 14 Dec 2026 03:18:35 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:35 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: abelvesa@kernel.org,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: sboyd@kernel.org, matthias.bgg@gmail.com, nfraprado@collabora.com,
        gregkh@linuxfoundation.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, kernel@collabora.com
Subject: Re: (subset) [PATCH 0/3] MediaTek SPMI 2.0 PMIF fixes and improvements for RCS
Date: Mon, 14 Dec 2026 13:18:19 +0200
Message-ID: <179724681408.601956.15794973031056793521.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
References: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 15fS47_WRf9sLwpHPO2PZHESF4-QO_JM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX4zC2i4/5FJgx
 7z5FXeCNuB1BP+2T+OhvtuaC7hnBkKuf7irnOBUSxaJqlkwZdi9oVXxuBYwW3BoAOlxJHlQaVOF
 DP3SazJ00ggEnuF71J7OJyx2TeCIjDVCm5gJE/32nWryGhfAMenMguixsGquamnCPlEPx3ToFc2
 2sVaquktN7MVYEf9vIHf/EYVGIS0JzihmGOmvosfVIOQPsS36dMWR2TD9AHNZC0QRKUItjU1hOc
 d1kXlLtcUtdsXTcZYxgVrUJTn/lnFRNKzIdVxF3LNGoGjiuNjIo4o9pFTj1qUi9BdHA732/1bq7
 UDicIY0+wgmTzhK1YIorwWtekbcRO8N3Y0ORS5NNFDfuP3BszuRM1Trmpl6wyfhnSOm1Fm3GqK9
 55Xby0Grbm4aUe6gSmmwtkPE/j3RweT31gnbCzuSABeLi4GKWBd4SIfKsRTFImijgQBe5fqelMz
 3RsUbS0RwSkXMIN3FaQ==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fd08d cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=f6TrSyLo-NIX-eIAxNoA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: 15fS47_WRf9sLwpHPO2PZHESF4-QO_JM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX0W/HRhsBXmGm
 E+ipMRWLdo5QIFKgzvyqPwD3wYn80uG35A9YrRLlppOxENkWnatz5iqo8I1bzyZR2A/fY4aS/3i
 itDXHcRDUDEed1tG99FeUF7dVBK0w4o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_031838_971700_49B5373A 
X-CRM114-Status: GOOD (  12.26  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 10 Dec 2026 11:34:37 +0100, AngeloGioacchino Del Regno wrote:
> This series performs a couple of fixes in the MediaTek SPMI 2.0
> controller driver.
> 
> Specifically, first of all, the bank register offset for the RCS
> interrupt was incorrectly calculated and would miss two interrupt
> bits (which never got fired in the tested platform - so that was
> caught by proof-reading the driver while doing other changes) due
> to a typo (7->8);
> 
> [...]

Applied, thanks!

[2/3] spmi: mtk-pmif: Convert RCS interrupt to threaded nested handler
      commit: b05a50e2bd26eee7d30de307231ef5a80fb473e6
[3/3] spmi: mtk-pmif: Set up the SWINF channel before adding the buses
      commit: 234647ecc92cd6bea7588105ca1009ef1b2d82fc

I dropped 1/3, since Haipeng Lin sent the exact same fix two days
earlier, with the correct Fixes tag:

https://lore.kernel.org/r/20261208-up-spmi-mtk-pmif-rcs-bank-v1-1-0ff46b780a18@gmail.com

The bit / 7 was introduced by ab1b3469fc28 ("spmi: mtk-pmif: Implement
Request Capable Slave (RCS) interrupt"), not by the multi-bus support.

Also, 2/3 didn't apply cleanly on top of "spmi: mtk-pmif: retain
controllers for removal", so I fixed up the context. Please double
check the result.

Best regards,
-- 

Abel


