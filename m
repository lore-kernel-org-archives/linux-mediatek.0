Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E0A606A31A
	for <linux-mediatek@archiver.kernel.org>; Sun, 27 Dec 2026 18:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E+k6iLT3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4Bv1+ri
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2zkXqrOhTn+OcZtuRtULClYTGT9wBFGVu4hlgflMvX4=; b=E+k6iLT3SBvtMw
	zzvM/AbkWyk4q0EDO6KA77FpbmVolxJkvSFP2MDBsuCAwJgUIiN4X2/sCmbyIs1yQggT8q3IHt45F
	W3ShtI7Pj2Mhc1wYGVvfz0m21QKfuoov3Jw3uQWxoz0XkG6VfbDKRhV4jLfXOlrWpZW9BjTgJv/S8
	vLPqsTNLdypxpuyV4di0PKxt5gNjZmp9ia4c24+voSslhi3ljojxWurjm6Nu2Y1mckBcKXpTOATb/
	k7quE4LjdaLOIc+bsC5fHAImAhi4zDhqYTcQIJ0ujyiKMBbeeCU8Wqhh3XfCNU6lSpX53/NM5Db5A
	0mtblws0VJbILOsqDCmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsZX-00000001Aw9-0IGA;
	Sun, 27 Dec 2026 18:02:19 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsZO-00000001Aq9-3hYC
	for linux-mediatek@lists.infradead.org;
	Sun, 27 Dec 2026 18:02:14 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38d03109f4cso698518eec.0
        for <linux-mediatek@lists.infradead.org>; Sun, 27 Dec 2026 10:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394530; x=1798999330; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2zkXqrOhTn+OcZtuRtULClYTGT9wBFGVu4hlgflMvX4=;
        b=H4Bv1+riFzUSgQXU5goycx0ZbvJt5boKYhYeXUSGVY1VZq6hOG6Y1FYaU/L4sAYRCQ
         lEFwk/+MPCm+L30rZNZU+JYtgxEDxA8qS+CPSDRUrLS0m6UR8XJvLYgrf/ui6hZcnXX9
         hyGGEPliaQv0/Ca6pqSzlIFKrhvtb9NSRK3P6oI+6uo0ZaJiSD/7Aygd4fu00F2y/U9n
         dizW4wHQJcHskQaUWT6eLY8Q3ulbFfwa9M2JR6JRJTXXvzvjkX2rYWOhsVezfC7nweMO
         +duD9TQEQZ/FFq2FsRtygtUzAdodGFlB2R6QcxszeXNTciYOV4J6nZeHmAUpl+OmPvJF
         FF/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394530; x=1798999330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2zkXqrOhTn+OcZtuRtULClYTGT9wBFGVu4hlgflMvX4=;
        b=VNItmo3aVP+YX4U7Sk+hu7LWwqjMImDPwj/KLfY9lpKrZ1UUdlNlBO6vpBzzC0uux7
         8HTQ8RrZIwHTq7pyCK/DVQvjQOpXvdzZnoP/ZU3vSDe3aIIac4j0NSq5ziH/IjP7PKXD
         LeNcxROvRuW0azWCL8fwPSt3OlKiszDMAvctkkpbdsjlFglQ3+6x0NxjbP1+6WX+J5xg
         w9ZypU3LSqrvUbN4zbn6Qo7e4h7+cDHhEIIgr3DFnnBr4rGVryHC5tpaOQQM1RZQIcmV
         CZTXfhEhfacIAI8xBKN64e6brdRu51gh7WB9C1spReXaedOAc7rrc+DHsCc27ozcKBlE
         ZRYA==
X-Forwarded-Encrypted: i=1; AL+hErFUg/2Cq2AVxbn4uCAE3zYrNSY3FaId32DVTcpld1+1Dkx6MsoTT/Js7o96qO8QW7TNUtu/cgPBxIgIa1evyQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uE2V5rF+IOspfNnWQstd99SMnVW5eN4T2vOrtlTee7zuBy5pp+S
	LXe0nVUZ3H6XcL97BR5qC0ds0tCcdI4xbDisMIhCwPf81hJAxNafru+U
X-Gm-Gg: AZFdTZesy+zCRvlOX2bJamsFV45dn5yY5gfoMBoOVDy7gHAKaG92LfhFeguPC7vw3So
	DOnrZAmpjvYO9XI6YdlkNdF5ik/tZSzickC5q928MBw1VZE0hYk9CkBZwDns4LGpIcnhyYCHvdb
	7JdcD75fw8xS8LMAnpnXI0GIhpVk+eXO0ziZWCagiuTy4idMM9QW/ttqwfMhlpMOXDl+yNTIRMH
	/kpSAxQpYfQ2BT2aGG0HEB2PzrYYZtRXaMXKhTCPoBLWpOfNzPmweTeYl0tHcRQabRfFNjPU9+L
	oCPRNnlpMIrlNxDh4K6NPWWqkh9C81jXpLJP+/Lu9ZOmjKLmW5toOcqW4Y/OYkydZBpFa+WXOxJ
	HKjv9cBHL0zo7Y+nY7HQxVkbEvkOLFfJMyUc4AfsuXhZ5XK7J+AZusizf611dWRpWpV7yfvcr+8
	ItzDcbA2zGZbbMpsGpAi+nEUk03qw1yTgtLEPsMYU+U6hxejfKe7fTdhlD5Hc2aTISVK3goKQ4v
	zcGTi3moN3YmfXC7PF7mwseccleGAeJga8O6ToW8GhjbnYGJrR/kD3uUCbAVb+Pjrjjl1C3BOTs
	5LtySO+cokaiGO2A0sb5yCsUjB3ZFmMl9fsNbfHyU2wTcgq7z/VvCZ4JLerB4Fyf7lBpO8MucuG
	+
X-Received: by 2002:a05:7300:546:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38b27827efemr26813963eec.28.1798394529573;
        Sun, 27 Dec 2026 10:02:09 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm52638819eec.16.2026.12.27.10.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:02:09 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: Re: [PATCH net] net: airoha: ppe: filter shared GDM port MTU by PPE
Date: Sun, 27 Dec 2026 10:02:03 -0800
Message-ID: <20261227180203.75095-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225025717.103336-1-yyh94306@gmail.com>
References: <20261225025717.103336-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_100210_941318_FF8D6D28 
X-CRM114-Status: UNSURE (   3.77  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please disregard v1.

Further testing on EN7581 showed that the ingress PPE checks the
MTU configured for the egress port. With GDM2 as WAN and GDM4 as
10G LAN, v1 programmed the GDM4 MTU in PPE1 to VLAN_ETH_HLEN
(18 bytes), so WAN-to-GDM4 traffic still failed hardware forwarding
with EXCEED_MTU. My earlier register checks only verified per-PPE
isolation rather than cross-PPE forwarding.

I have posted v2, which programs the egress MTU on all PPE instances:
https://lore.kernel.org/netdev/20261227180136.75068-1-yyh94306@gmail.com/

pw-bot: superseded

