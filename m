Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4DEB606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 09:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ks7Ej1Qh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QVUXS6ZB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6MmxzW1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NoBecSJAJN0Qt+h5779okSM9urkh0oLw2q+SNQLLz0s=; b=ks7Ej1QhqnXX/b
	J8G2wxBH9LxC2HuLcSxWfXpPoaOkk5nXJRVheDNW7HsW+CHB6pO6jm/D0HaCyouCqlLk5d7U970P5
	Qg3K39j3Uu+eOugMkANUXHhJPeBblMih9X2/Qgzi14PXISSeKSShZav8d5Zk9yoaY0VolTcxnyBoI
	tA9iznczR0z4gBvbenYpzTI4Z01IRDZ01xgVqJfhrXMqZQivh3H8lsgHeyVez7lkfwloyFle28Fbd
	PntJe1pnPIHYrIcfWxIqCMTcItqj3fDCPRIDhqB858H55cXLZvAqqZkZR7VeXBA7Me9dIOmM3p/dx
	RrW93+BTsYiyG+DFjg/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE5o-0000000BPds-2CK7;
	Wed, 09 Dec 2026 09:36:08 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE5h-0000000BPbk-33WX
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 09:36:07 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aGTs1467328
	for <linux-mediatek@lists.infradead.org>; Wed, 9 Dec 2026 09:36:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NoBecSJAJN0Qt+h5779okSM9urkh0oLw2q+SNQLLz0s=; b=QVUXS6ZBue8Sx145
	kunemYUdnNkuyHnNLgdBRe4Cos7NdoWq6gWCQUnJWfr86LOEmzB44DVU8eXTNu+h
	1a6gANM6U8wG8m2OFfEoob0C2GXWwiV9RpmJi1l3u0RAJeAHerg/AeWxuxQgnxoP
	yacuX11vejGl7JZQyTlz659S2df6GDcNkxWfn6TTLhE7Q5um7WFbPB1Vj1KD9tvK
	F8bYGgNI9Ylx3iOfi1AvTM505auszkrKXJ/h1cfK1S0TIjZphf0WgFpAIFbKf/hj
	sSbRhuz891CPDpyVsGdViI2An7Z/M0VlLoCkRrdhP+Hm9dpuBkdbVNfRZ0UALiCU
	nT7wBg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jereraqb8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 09:36:00 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-943fffbc5dbso16623585a.0
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 01:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808960; x=1797413760; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NoBecSJAJN0Qt+h5779okSM9urkh0oLw2q+SNQLLz0s=;
        b=J6MmxzW1bNQ+C7a78qzvNlQbcVIctBcmmZArpp4X/1NFRPD0cpo65iK2EjzCbomvAm
         JrTpKyzsJlMa4RbNt6cNiIR1T+FBPdNJvUrSLRR+LucAXeFoHyBQMh0kRv0rcMruqT/O
         wrVXTjHY8OkSiH7B/Rdr4HscMUZeFo2q6mrNRMTpm+KptdqIDVGS8LqgBtlYQClPJQmL
         JBRWFAk50ZGLHdWrFXWJaQJMQYjLRXbJqvmc3CtCouOmFsMllSKJBMO4eoLcAInPxA48
         901NwOq3K8dEkSWsU68TFK3m4JOgoYteecVwIp4PCarwcu+D2wVQIk+OTAZ1i0ul9c5F
         ubfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808960; x=1797413760;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NoBecSJAJN0Qt+h5779okSM9urkh0oLw2q+SNQLLz0s=;
        b=yE6XLLh/of1xpqs8RdwFfMnuWajvQbdx0g/jiIaF+VYgock3BHB7Tn2xEctmR2TYP6
         0ymtcAvX1uQShrlGf4mdte3lcJdTX8sQtB138TT1te4euON47ZPDRK6n016CdJ55aTKF
         EAKv5NQHxIAMvAFzHiBN25qFXhdgd7bDwgPBEcH7oV4RY+/zO+HH6StPxuLGMYw0hzym
         HZVWREWvhYTW8CJI+fSpvZNp7ahlDl/8Caj8BAvxTB2Tj4Y3Kxvweqzy+Kfpbm9wXZge
         CjtuAKuZ5h8WfcADIfY59iRxgF8mvPBb+MNg3IN1qZ1WofhmWw3RA/GaKaBpI/oC66xa
         h+mA==
X-Forwarded-Encrypted: i=1; AL+hErH8GL2LkqzhqzEC2+fXOzEA1I/cPomX5XyDtUiGBcOG/AmT16Z2/LGtNJ86Ym3WLQnW8eAz7Vz5PKuKC3AB7g==@lists.infradead.org
X-Gm-Message-State: APuU4Z9RbWjHcz8lEiGqhtomsqIe362SydBVPVOwMDd26YkLgNWYG7yG
	1xGJxLJKedMevcsPUhG6Byk2iNnXvkqX4JUROhzU8DEmQbA162R5CtogBCLuDv/xPS4yAcF0Ayp
	OpYiVasFiA5c9nHBTiQ/FbTyQKltLGmhGL5rDAJTB5xEJD3ONpMlWGF7+Oypn+/f07SWGkaF0eQ
	4=
X-Gm-Gg: AZFdTZdGIdbr1XYdnY1UywHJ3Ufnu711mdslwynwuQQ7iTMxlvF5bXuCwJDb2tGnJ4K
	Tr6n1/3l3w2vBPz5Z3XWlPdWSdrQQWkGmY3bFTw7WtmqvWtI8c/BFcWCxqRj7LDmMrdHr/ip1Qc
	f9C6hv2hCawoTdYWZAXKpAAAlLb14MJDPQ92shqosMJSz8IBpTUbrtHPPR61qYGSROSyRLw84bD
	n+DAY2Vcz80dp4C9renu302cIQgCB+d78BBv+pRjc614ErQaMwtK+YGIIflkSba0euFdH71dfAS
	nkwkHF0LVVw5W5HwI8APjEXEDfzRsY7Z4KjNwSVRNsYbLJPO+8oAPxOOejdKT0Vj2DLDIzH+Ye4
	+uXxIADIufkEP7fSWd7bgFK1rZkdaqcDp8I6JjwlSa1IuGbNui7wsqfXyF/YW2/G/i4w1Mg==
X-Received: by 2002:a05:620a:241c:20b0:949:7642:6de7 with SMTP id af79cd13be357-94ac9340c0bmr97228685a.2.1796808959749;
        Wed, 09 Dec 2026 01:35:59 -0800 (PST)
X-Received: by 2002:a05:620a:241c:20b0:949:7642:6de7 with SMTP id af79cd13be357-94ac9340c0bmr97225785a.2.1796808959313;
        Wed, 09 Dec 2026 01:35:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665c58fsm518956a12.22.2026.12.09.01.35.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:35:57 -0800 (PST)
Message-ID: <a16ecc1d-5b95-4f29-b173-ada503c22b60@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:35:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 12/14] thunderbolt: Increase the lane adapter link-up
 timeout value
To: Chunfeng Yun <chunfeng.yun@mediatek.com>,
        Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Sven Peter <sven@kernel.org>,
        Yehezkel Bernat <YehezkelShB@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-13-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-13-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX44CjH64zhLPJ
 8PRGwQdNgoJ2xjsWW/5HO5RzdcwPLZYE6EuIKGg47LlwrDMVEjgCFq0u/bHuFnIgEZ3RpNoj3SG
 kfG564j74y36lbVdonM43i5I8ygu0PnBV2KsMLtK3N140Td6/yCdixsqhHhW5nvLQhys8B6S9em
 knmVzctVZMX1d20S2vzQslMYp7WsxOLCv6h+IRnxB0qD9y/kyVIkGQRxbsNLqIwqhurKdvh6Q1G
 gL2Ujn4LmAagjGFSznSzncuZwJcGmVyMJ01nnSGWoqwSgO5/r+UWhBz6PRvLAwrW3tummM5PMRy
 G1BSq+KWaVJ8YrKl9lN9vMYztB/+6fiMwrJegTSqWv2+sjCzN75aOuUIvh+wx0NJZvCCFeY7oX9
 3RX9d61jNtPtscyDtGQoi2n3XYBuNUssIosdKzrc9/VcDJeAL0XZH4eAClNZ5BRXOo+gx6CqGH8
 /w7IGh4jWNnJm+MBfDA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX3w/QCTTaewzZ
 Utl1eNwanq+cNSBlRrbDd03wCaW4SL3/G7Qhli60BG5EK39C9GNwFsyYAxHI5eC8KsIAHE3a5WF
 vVtQJNUZ34jCGhClxnmlhOAkEvGSoUs=
X-Proofpoint-ORIG-GUID: y-vEmomZVwsrbg7cxJH-FD6sXZ9ciiRY
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b192100 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=s7ejEvQg8AGIjrOnqhAA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: y-vEmomZVwsrbg7cxJH-FD6sXZ9ciiRY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_013606_134873_F3C2B1FA 
X-CRM114-Status: GOOD (  11.85  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> when plug into a USB3 device into USB4 hub's downstream facing port
> to trigger USB4 driver wakeup, encounter the lane link up timeout
> issue, then cause USB3 hub disconnect:
> 
> thunderbolt NVDA8100:00: 0:1: failed to reach state TB_PORT_UP. Ignoring port...
> thunderbolt NVDA8100:00: 0:1: lost during suspend, disconnecting
> thunderbolt NVDA8100:00: 0:4 <-> 1:16 (USB3): deactivating
> thunderbolt NVDA8100:00: deactivating USB3 Down path from 0:4 to 1:16
> thunderbolt NVDA8100:00: deactivating USB3 Up path from 1:16 to 0:4
> thunderbolt NVDA8100:00: 0: TMU: mode change off -> bi-directional, HiFi requested
> thunderbolt NVDA8100:00: 0: TMU: mode set to: bi-directional, HiFi
> thunderbolt NVDA8100:00: 0:5: DP IN resource available after hotplug
> thunderbolt NVDA8100:00: looking for DP IN <-> DP OUT pairs:
> ...
> thunderbolt 0-0:1.1: retimer disconnected
> thunderbolt 0-1:1.1: retimer disconnected
> thunderbolt 0-1: device disconnected
> usb 2-1: USB disconnect, device number 5
> 
> Completes link training at ~1.48s (with two retimer) and transitions
> to TB_PORT_UP after change the timeout to 2s;
> 
> In the USB4 spec, Phase 5 (Link Equalization) alone is allowed up to
> 1000 ms. When add tPhase2~4 (200 ms), and retimer transaction delays
> (tCmdResponse = 50 ms), the physical link is allowed by spec to take
> 1200 ms to 1500 ms+ to complete initialization.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

