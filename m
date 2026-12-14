Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3040060A2639
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 11:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jUh17oc5;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gaE2xaB4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J60e4uyi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YAlyIf4JAn0lLv6p3oNyIg+EWzP0aqlqFC6OXaIecrk=; b=jUh17oc5ZIvcEA
	VNPeOrIRdypwfSkZffzeu/tfLMNte4E2DTZmFMZusi5o4DVHil0iSoinr6VKHZtUzwOj27n+NSt21
	ddTVo6pAOeh3cRl2pFblC5Uof+LeZazhMN54TMSHOywUO0E/tlFtorByWGMcDP4tkNLF0XghrONuo
	yttfPtRxDJrI3Am0o4Mw2W0W3+pRxqIusmK3lLU8LWziFJGuefGbSsjo/ShIFchp1fSNtWwGL6Dco
	UW7QNtQIglQzGONnDqiRLKHe3iWbI7sWwt2bOHgsnJ4c863CIXuNwN0EgxafhnOIcfqXMTWGJ8Ie5
	oxJTd2zfd5rc1F54ICnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd44x-00000007Jiu-3jQQ;
	Mon, 14 Dec 2026 11:18:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd44l-00000007JZS-1ztz
	for linux-mediatek@lists.infradead.org;
	Mon, 14 Dec 2026 11:18:41 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHW6j039306
	for <linux-mediatek@lists.infradead.org>; Mon, 14 Dec 2026 11:18:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YAlyIf4JAn0lLv6p3oNyIg+EWzP0aqlqFC6OXaIecrk=; b=gaE2xaB4XLg9hay0
	TDO/F06HRj5C9dJDjiTSovvPfyVNA4s+CU6RK46/AtZNYznM069HGHtgAM9Z1BCM
	TqrZx43ABvX5zn+11NvNW6AINN0OZxgCHjSMjaZWJXjc0YAgVzIaSxyjPaNBk2q7
	AytX3Lg914UZURCQqTiQuyh8lXyRRuaOA4m/1Y51XhKXZjlbpiR/QUOD1i4sjaz1
	hWnZhvdAXGfmrbGR9Wkbn6FzPpQffTtPE3/FkcQTG5eg7qH5rik5Hct9q294/5RN
	r+h/zDws7RWMI+lOFf5RUeSFCB0TBIYZwgAy5zaa//eLCTQqp7CLX2ouBwfff2H+
	qhFeDQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2gjwx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Mon, 14 Dec 2026 11:18:39 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a12a786133so2436648241.2
        for <linux-mediatek@lists.infradead.org>; Mon, 14 Dec 2026 03:18:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247118; x=1797851918; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YAlyIf4JAn0lLv6p3oNyIg+EWzP0aqlqFC6OXaIecrk=;
        b=J60e4uyiezKgDw8aSUidPbhvw1CLQullc4UBOvKXtPLNTKRxnXfXNrjHxwKQVhyOLA
         j4vSHiWLP2UUpYYWyICsrYfwrjJi++Dk/iGXdgAhImq0B4x5/cHOWF31Xqf4D6dWkWes
         HQCpi+OF8BU20bdgQbR21TPtB4avGq7Bt2wyihOLUTeMnL2luqBnfZEPWgPY8Tqe864J
         y08kpKMiQhb/Vm/GRm9dVp6xVpPc+jNBNMz6eUTg9HEjDEwo2zXY3W1+6K3HMc1KHcll
         T6LJ8Sr0MkRuzs5xWyZfOCnviALyspu7NJUW8hWHPLiUTfYmND4anmisdnmXfbeMs94d
         NX6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247118; x=1797851918;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YAlyIf4JAn0lLv6p3oNyIg+EWzP0aqlqFC6OXaIecrk=;
        b=js3+2XTDdqsFyNdJYhnkrPgcG4FCtGThg+NsEuIAyKXnZMeKCjF/3vehI5ZVoMLx+C
         lhmTS+LL2wxOg1clOaigSUo9C7rwN0+MKdVcaK98hdnGj4VUOxwdFCIkeF1iTl/Caa6T
         T/RRVt0vvJSUBQeAHfIpHZcMCyMS97EjpDFkagwnqyv99mJAkNEXEy7thWcOsRb8BZ14
         S1j54SziqDFreHKlodHDYYqLtDewwTEPIYD572dlR79Mmer4t1f7sW2jWsu6cjfomvl1
         FlfsQuq4IHDER6FuvYuBV0BXu6+IY1rAtybJeYhZ88VII3RH+1bUWhARgMKpfylGTJLX
         2Shw==
X-Forwarded-Encrypted: i=1; AL+hErEoi6ukVr1xdRshXguaB2yJNudCARyaC0Z3AjgwgoSeRUf8df+X6KHgBPC6i7Igdaz+eKzp3p+im96GVPVUnQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGzVOzNxgF7L7LlAftw+nh4TKtXBTMTUwsZBttodvaPudcmPrhf
	oNBI/VxTRNk3pkIXbVdK8v+kGyD5C3ll/0GxIi3GZfgj7q4MR42yn8RELHXY3b/KhGrHDWjwFI/
	OjQE8Q8tDMXfgtGFLhgEBGydyJHxGQ2y8dRZ15mhjGsgVF5koblwwLYjUFAJf8TrrUdpND3knfp
	A=
X-Gm-Gg: AZFdTZcI1BVmoSMgPjzGue5gEH0KYKnrEMjvIDLE0LhDo41ObwyCd8kfCjR31wMXskw
	o5R2ZhtSc08qYf76/vkl6jpgLCmLe3ZbccXchqC8eWyTtQjI2fAfpNcgDSiqpYJ4ujgEPJmHVYJ
	V6FnMDFSZTGy0yjYUNV6OniORv/PBxNnGh5pwKDmTe39q1v6MuWHaRJFDLRKExBZRmbAIpw/jPh
	4GXIKwq66jtyPx7ucCFhka4bbV8PH1TFtJp3lOMfIpAwqsgn6ZwsMXcmIhqxLL3Mv1iRMp7m6sj
	0O9MbN2a8t4FNBwbFuiHagZEjT69YHkAoa1SYG0dpEn2uM0KmuhfWF7X4UrjOQ6xeteoGXCZ3G0
	/LAFQfr3REC2KaIi11ZtpWZDVuuMpIzOQCTdSrYBTTQh1T0aF8w1sG2Y5IFw5CwOtKI9GPQF48f
	XNd2xvfVjB
X-Received: by 2002:a05:6102:5489:b0:7db:19e5:ca0c with SMTP id ada2fe7eead31-7db8e196b64mr3092554137.28.1797247118014;
        Mon, 14 Dec 2026 03:18:38 -0800 (PST)
X-Received: by 2002:a05:6102:5489:b0:7db:19e5:ca0c with SMTP id ada2fe7eead31-7db8e196b64mr3092537137.28.1797247117427;
        Mon, 14 Dec 2026 03:18:37 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:36 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        =?UTF-8?q?N=C3=ADcolas=20F=2E=20R=2E=20A=2E=20Prado?= <nfraprado@collabora.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Haipeng Lin <jimmie.lin@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] spmi: mtk-pmif: Fix SID bank calculation in RCS interrupt handler
Date: Mon, 14 Dec 2026 13:18:20 +0200
Message-ID: <179724681408.601956.8034846678791344366.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208-up-spmi-mtk-pmif-rcs-bank-v1-1-0ff46b780a18@gmail.com>
References: <20261208-up-spmi-mtk-pmif-rcs-bank-v1-1-0ff46b780a18@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fd08f cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=N0kxO0_B7cy9Ro93dEsA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: llCIVfEBQ0kq-RD719Q1JopXGbo1HXA_
X-Proofpoint-GUID: llCIVfEBQ0kq-RD719Q1JopXGbo1HXA_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfXzHqyUy59Mqn/
 M0F2XEIzfqu2hPiNOjv+kn4HnHZvn4sPvRMOVQvPZt6voSvU8oI9JySi9ptGOpbgUvFxyYfmerB
 ZzPHY4qT2RwFLjBBQn32Wc6le4uOcNIxHhXxSwQy8H834jBqqkGzxm+Os4FMpNlfW7E8/gFaARp
 vWxDyAoA9NBvayCkhm+07oVghdfcfAFRTNvr9bn2smJprRTsECCUAl7ixbYhKR+w/NDkIHp/pKm
 43qqG5YzdMmldjEas2l0UATPkjbR8rqyx22zECcatx9UZ7iEzn2fP5eiDBnXCqJOxwf/3sTcKpX
 dqIMfWKwPXC9kSZWW8k9n2iSyFFO9HfewadOCAxDAlneTPT25XpacePNt1KqdlsvjWKyQN5jjxt
 fZHVYFVHZieBo8SdUqi+ZWXph9Y/nvze1J8QIjAeOZJFYhGTnZIHfYlyk2EoaAT/7O5hvbXOZH3
 vNtPWBRS3lAGLK17kfA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX5+m3h7TfWCYv
 Cbu2oNs7SC3HeBwA9NlBaODT7sNo3JFnENGV+2gXCuPUMV1AoKqw18xE81fC4YPdM4S9XxjiVeC
 ND/3OrWXGdv+TqOcn9g8cJkpH98+Q0s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_031839_515623_98DC8B83 
X-CRM114-Status: GOOD (  11.05  )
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


On Tue, 08 Dec 2026 01:16:18 -0500, Haipeng Lin wrote:
> Each SPMI_SLV_x_y_EINT register holds four 8-bit slave status fields.
> The clearing mask and mtk_spmi_rcs_irq_eoi() use an 8-bit stride but
> mtk_spmi_handle_chained_irq() divides the first set bit's position by 7
> instead of 8.
> 
> Divide by 8 so the calculated SID matches the status field and each
> iteration clears the selected bit.
> 
> [...]

Applied, thanks!

[1/1] spmi: mtk-pmif: Fix SID bank calculation in RCS interrupt handler
      commit: db09bf5cd728ca1843dff5b9f336c8a4bc1225d5

Best regards,
-- 

Abel


