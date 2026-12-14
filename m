Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF80606A6A4
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 11:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KUvnv2da;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmBoy7CV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=URJTm83V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=V/rSZIj1LOSUOtzsqQ8jOdwKA9UL3emzTRihfzgDmf0=; b=KUvnv2dag9Q27I
	493P+bl1t9LH9NwmBXi8pqVPD12oyEbXQdRqGF3YAVbObjStC/9k0VomJRIdz/HikhUsWDR5dB0Ol
	B+V+1z/akaEuPlMw85mOrJkG1Hmbl5UFuGFczxFzxWS/4+ljMDzutIz1nYxlmm2AXlEwmCi/8+tUH
	Cn7jQ375bNg67RfqgUG0hykzamQ0s8LCiuWxtIFF27f3M/3n3mnIsQG7uGM6z9VC+KJ+bldgiElv0
	ojUrYMSE8hCMRIB4p7uNbZ1zjwUniTejlZG7FmTT+42UaK+k7ecwNwNZcO21KxxC2G2gmnGP0OdOQ
	gxUmepqiqZAdjezlcEfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd458-00000007JqY-2HZy;
	Mon, 14 Dec 2026 11:19:02 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd44p-00000007Je0-1M32
	for linux-mediatek@lists.infradead.org;
	Mon, 14 Dec 2026 11:18:45 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKXp1995025
	for <linux-mediatek@lists.infradead.org>; Mon, 14 Dec 2026 11:18:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V/rSZIj1LOSUOtzsqQ8jOdwKA9UL3emzTRihfzgDmf0=; b=SmBoy7CVyZTxMShi
	dDoqCescBq5weD7oaXy+NG/V1u7fuiSQQtWQVki35xWpGCr6GvtqtV3gfp4Q45om
	WJFn1+4ik08ruNwlvfPn7apLpeXMAB59s7ohyLZC4gQVyWA4je/m66cS/z/Wl38t
	dMpLhK1H7bJGYkwdF3mQ6CpBVLgQKnq0hLB4pJ5Zhh6zQa46BiOrZHATUCFuzu7k
	1iaYAqLlezYzsugkNlxfmN9qs4KpTQRDYVRPzgM0Jl9nYpzouy73s8F0zluNZoVa
	4ZcqAVjiuzi6JQporpQTuLse5A5TwYsVNvPZQMwLTuum3vXjA6GxK0Q0pq3ngxCH
	vCqEww==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0qsq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Mon, 14 Dec 2026 11:18:42 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99ebf2756e9so323225241.3
        for <linux-mediatek@lists.infradead.org>; Mon, 14 Dec 2026 03:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247121; x=1797851921; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V/rSZIj1LOSUOtzsqQ8jOdwKA9UL3emzTRihfzgDmf0=;
        b=URJTm83Vt1Q22eqJbZa/cm0sHmGpuTDzvv33MrOxCYTeOlLrabwEYkv6RfBg3FIz6Y
         hEhjQ41DuknFrRu9z98S2G72gEUdOiUMaFDkm6x8sYOpOr9Vxg4LOPFSWFadUSpZKPhN
         4Aj1jiSa71Hdy1iC3b/JrICmupIRn/WzdAVcL+rOBtD41vMMaq4chAdZVumQo2bD7KOP
         hwL3PjQvooZkRs/HvnhWYgmPjBhPvT5DnoPGmlaC+dC1WNN2dtfgJkbhzhtaFi1dWH0o
         mYpRGVrioNstQrwTq3HUjEwwSttDLTRDUWFhs/PtUfgvsfiJI3OePRng+x80kVgXBvMc
         tnzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247121; x=1797851921;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/rSZIj1LOSUOtzsqQ8jOdwKA9UL3emzTRihfzgDmf0=;
        b=UvIcuZ3dtilXEXAFx7qqBQHcQPH/IX2rFyr7FQUUI1uIsot0tafvsbJFg0lNMHOWFa
         1GfFcom7+7dpQg4s/N0kR0hqOgJnguF9yolL6k6PfzF71txX5whpZFuEUdH0JX55+r7A
         74nXeWneaUcxyR7DwcPgxe4BSmAmiNbke0wN7KP5TfjbK8/0zj0r6RBrJu+cuIirNcug
         2S2jtf8avRJHJuIuhOsz5JDA22LNb7o79eW71qZ3aRGQ4JvlP6ffsh9AFWdPtp9OxJaY
         0XtgcMfaHGEExob5LdssAYurSgg3cMxO6w2RhJVsgTU6ike/sOUHaapOQymsHGRtguZe
         znaw==
X-Forwarded-Encrypted: i=1; AL+hErE9urJoq8plmXbvxgomKa1euW6TYrkbvURxNqVcPoDpbiQklLQRyMhtD+qb1Bp9SdbSWL5hbnEX5lKcDWqHWQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGWLogcsI+Dt9RJcFANi+hmsJCeuJIDe+kzOmY1UeckDpGFvmjQ
	nkjPJvo9w5zJ/Gp0MZq5jq4bSc3KiYzOCEsQddwIkx310GD0AbnY5PqK3NusWempHPRYIQpv6rW
	MqBuPA7eofIkAunwZG7YHreVrQTB7RaxSlVCqm6J4hgMjVm75ACtkAjg6DkPG5MPx7cF28cVkWy
	Y=
X-Gm-Gg: AZFdTZd+qmdgxWIOYjJQUCC44URYWfL6ASOziGEsZXTiJwMOCU1mRIqqV1kG0H/C0Oa
	T+4cdANS+zBcmXXlcl8LF1ERVN7NR3uXJvnHhRKk48MZiKJMbtWppKWzUf9HK/nM/P0dFilPWXj
	8hIHgRbdWU7/6/hR+mknDQ4/rq4uSVmcRxA3GPkc+WPO4f4yPDjkUlJ0FC7n60jZgpnih5Pl/7D
	mAKAiuMHZxXzuJmjP3c0YMHi0BLJr51yF2aP66UNtBvPSeNucU+afenh2wTjSbz3tEs20wOiSs6
	r4FW+RYSA1WS/xWkl8iM3ds0k9K7VVsJ+ymX1IzlksFLY6NSeDplLjOeRODC5DTcjwsDb2lADs6
	2CKbNMAuoykHTSza5IgNrsT/5MWHFMWqAjotItvLZxU7sd3eoHLnAyGuc5vMrtiDE5LPzOUuZ2n
	+qe0WxmMEt
X-Received: by 2002:a05:6102:5094:b0:7db:af8:66dd with SMTP id ada2fe7eead31-7db88cef6b9mr3034115137.18.1797247121365;
        Mon, 14 Dec 2026 03:18:41 -0800 (PST)
X-Received: by 2002:a05:6102:5094:b0:7db:af8:66dd with SMTP id ada2fe7eead31-7db88cef6b9mr3034104137.18.1797247120729;
        Mon, 14 Dec 2026 03:18:40 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:40 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Avi Weiss <thnkslprpt@gmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] spmi: mtk-pmif: retain controllers for removal
Date: Mon, 14 Dec 2026 13:18:22 +0200
Message-ID: <179724681408.601956.17172843923612753260.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261028094847.764747-2-thnkslprpt@gmail.com>
References: <20261028094847.764747-2-thnkslprpt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: WQBdJYtJCx17rQzWBK6BFD7zQlAIeVbt
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fd092 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=vSNd-Fa7lg0QEwYS95cA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: WQBdJYtJCx17rQzWBK6BFD7zQlAIeVbt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX7CyZrrWDVQ8m
 jz+oTFQ2xyOBlXqcK22rbl8ByR1fSPrXGHxZ3yrD7+eSmHieJig/sTjgj13Q6hfdtxlLg9MCogw
 Y5b7sMBRxMTOo7qzAdG7CRdmNQWrtQpO670ggfIeaxtYevcMGnkJicO1Ri1GC4qUnEAJ9GquOd4
 EQ0B49wITpvHoSOfYzeoYgAbCKkpYGUvh3sqDq7uoGrh608FJm/qk86xdqC/51UD2O9ODhsXUAB
 0WOACg3rqAgNsx0ukacLekKk2lxuzBeukFT1j2IvSpZ98QJp77YfTYp2EXQkaI8wglR7X4GaJum
 ACF6O0DJUd4iwWW6T0YN6LCGbTQCA7mO4NlQ3dklOFTVjGgWN7I5kBwBPPxBMNVolsgU1xPhh/Z
 KWNZ+Unaty3VyvFhvZ5O6s0N4YbmJBLiB2mO9gro+rB/eFTrIYN2/YH9x1p8TBQ6Sn9qLsTNuDm
 sCXMjTaglGAa+fqjrRw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX6Zmdz/o8EHtt
 5KwU9mHnfj95TvNMz0I/FZRbSe0RpRnzYmtk/vVX6luw48AZGD9MB7C3ZeS2VAV9QqpgqTZ4YQ4
 QqdeM/eyd6A6QKhX73acpXQv+WczMxM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_031843_397606_60106A51 
X-CRM114-Status: UNSURE (   9.81  )
X-CRM114-Notice: Please train this message.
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


On Wed, 28 Oct 2026 11:48:48 +0200, Avi Weiss wrote:
> mtk_spmi_bus_probe() stores each controller in its private pmif_bus
> rather than the parent arb->bus[] entry passed by the caller.
> mtk_spmi_remove() checks the parent entries, so it skips registered
> controllers and their IRQ and clock cleanup.
> 
> Record successfully initialized controllers in the parent array and
> recover their private bus data when removing them.
> 
> [...]

Applied, thanks!

[1/1] spmi: mtk-pmif: retain controllers for removal
      commit: 8deec6eadd7b166943673d301e1c99da5898dfd3

Best regards,
-- 

Abel


