Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77290606A32F
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 13:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XRmPd3x2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnhPCK3v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j0+O0NZSfBNKdq/zaZbMMZuCAO8HSvS3OijKQ5opD0k=; b=XRmPd3x22uzCpS
	GKDBc4BAx/yxjylYPKjodM0qSki09751RROT2OI1TXvV09pJRkEz6uObXsrRf/geA+LoxRdAYwAx7
	NJWwMpQmgXkDC6YWm5nE5AmFEr6FZtkQNa/6uptyqKDdxK2g5byg+NYSVeNtC1gwVbJb1vSVxT3zq
	Ycx4EnVK8HNyeloNewtz536ieXZQ+fIpclG1B/BNOYFyNGg6mbJ59CgTC0T1j65It3sjynzRMlMYF
	JzJfAuDBmonLJsdBBmIugYx3FM+lXd3yYu0cDJm9h7DR0kB9vnCtpw97t7jDKo1GTksODxFCA4TaN
	Ik+g2K7njvOTuBNQmuyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavan-0000000981H-3xCv;
	Tue, 08 Dec 2026 13:50:53 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavZo-000000097ON-3HbA
	for linux-mediatek@lists.infradead.org;
	Tue, 08 Dec 2026 13:49:56 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so44789135e9.3
        for <linux-mediatek@lists.infradead.org>; Tue, 08 Dec 2026 05:49:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737791; x=1797342591; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j0+O0NZSfBNKdq/zaZbMMZuCAO8HSvS3OijKQ5opD0k=;
        b=hnhPCK3vdWhLcdlSbdTfnKBcyLI5zeuSreJvN+7fOVHP74fl2SW3SK6dshEMz4xSDh
         YvgsY1evyqqpLfJ5JpSPWBgx6wvZ1qilHzfQVljrCJJqdWZsmmUfCGQWT47YdPDAD3Tr
         5lDIKTUeha4xv+vTqjuBZPds4kCCe5S6vSGINdPRaCiIJmB8GV+y1dW3RPhznr8Wl5tZ
         o963lIcsOFm+ukxxBcSvNmexVv2m2+pgNUd8Iqja9GAMoYyWkwHNZzryqm0TNCxlNhZu
         NssdVQKsSos429R5G7WD6ZaksqmDrBII1Mh/N4hr6Z5VKf26rchN8weEoGJ/IrhAPbFL
         iT5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737791; x=1797342591;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=j0+O0NZSfBNKdq/zaZbMMZuCAO8HSvS3OijKQ5opD0k=;
        b=q3pdHkyKY69aAK83Bwtkv4MbKyr01iSdhi/+yIS9fHPWF9TfjgiOIvaArT+7wdLaiF
         RLhyfGVEBP9A7yCNZFQplca5Zgyu52uciFa8xzFU+EkaLtW57RbygEvZp1GiDP3UAo0n
         nlFcCU9LXP6WHVMo6qyW7IQPTtT76z+/A7RYySgQq9/dvrw5XX4HUWr87YGOC44rC2u1
         rpZTsf8pwcVmaodiD3y1/V90871Q9I7LsoZklbHEClC9A25UOwu5jfgSpN2X3sCWN+Hh
         3v26ZaMapxU+9S8PBFUockv5HHXMKAEMz0fD3U/gWI6MOMPxYa5GpDoT9aZuH+eR6ilg
         UXiw==
X-Forwarded-Encrypted: i=1; AL+hErGlskpKH5CnKGYWmFKl5WnlGjrndB70LauG4OsrUONsbP568dMR1xBooHvBZBgETpaMYnYA2qY71HZzolGknw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8UtjW1m01G3wRVyLBUY8MsojOP3lUqZNVCA4sMXf2qcoZVtir+
	JTiTSSskT9NgALOY+25UK/DRz1ExNRyoqFajpM0669WCl3yfnGY4Sl2H
X-Gm-Gg: AZFdTZfUr4faUnPsY8zKRBPzi2t1JMXKOH+RXorHCwc0Q+3Fe2o5KmdTnxF8k6cUTcT
	Na58sEjeoMbO6EhC68Ayd5yjublIN/LmrrjmyGbO5001khuC6mo0OVLUWZDvcs/heOBpiU8LmT6
	82C7c7cOzOJ6dvgwhEKsZeSVQC5J4Ha9MUmBm+srdS0vXAs5rJ8rVuEg0S103l2/x2gN00eDQuN
	LSyZQysKkAA/+fHpL2bHBeXpLmg2jbAEbGzQcpBfXC5u8sHTLWUUL1rW6VyWlT0BoWqYFKFx9sw
	BdUPcs/3xF6yddND8R4gAUbUYuvU6OHHbG1SsJcx/HCuKkT6EuCBl2Wh8diskp5zagXaXk6QVAf
	rTnIy/USINl2xc2nxb/fbVrbN6EGiKtnCgWId3vlcd1LvtriDEvzun5ZYfUOk9ajsGqqV6HTxLx
	awFF7Uv2+tXAYvmrM2JWk3MrYCgLPMh8dhqlltuUXrptrOPd9gvTYcZFPvVYrLvsj6IwctYFGfG
	uhf78DtRqIFriuOy6ZldaFzckH53TQmd0a7skPd0h5Cm3wZtkrPkfbCDtKPUnFSjS5z/mWowbfm
	rkVU5S6IblniJMCL58CEmRI7ceGuVptWcNEXZPKAFq8y2IYmC9LVXfuWHWVU/NXpetW5v/CF4qT
	RHS25GV9ax9ly4syUxg==
X-Received: by 2002:a05:600c:1d15:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bbeb8dd644mr298459035e9.22.1796737790807;
        Tue, 08 Dec 2026 05:49:50 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:50 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH net-next v24 10/15] net: Document PCS subsystem
Date: Tue,  8 Dec 2026 14:49:04 +0100
Message-ID: <20261208134922.236684-11-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_054952_992947_BB5FF49A 
X-CRM114-Status: GOOD (  33.74  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add extensive documentation of the new PCS subsystem and the fwnode
implementation with producer/consumer API.

Also update the sfp-phylink migration guide.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 Documentation/networking/index.rst       |   1 +
 Documentation/networking/pcs.rst         | 263 +++++++++++++++++++++++
 Documentation/networking/sfp-phylink.rst |  44 ++--
 3 files changed, 281 insertions(+), 27 deletions(-)
 create mode 100644 Documentation/networking/pcs.rst

diff --git a/Documentation/networking/index.rst b/Documentation/networking/index.rst
index 44a422ad3b05..3fce8f6ac089 100644
--- a/Documentation/networking/index.rst
+++ b/Documentation/networking/index.rst
@@ -28,6 +28,7 @@ Contents:
    net_failover
    page_pool
    phy
+   pcs
    sfp-phylink
    alias
    bridge
diff --git a/Documentation/networking/pcs.rst b/Documentation/networking/pcs.rst
new file mode 100644
index 000000000000..a933a674f38c
--- /dev/null
+++ b/Documentation/networking/pcs.rst
@@ -0,0 +1,263 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=============
+PCS Subsystem
+=============
+
+The PCS (Physical Coding Sublayer) subsystem handles the registration and lookup
+of PCS devices. These devices contain the upper sublayers of the Ethernet
+physical layer, generally handling framing, scrambling, and encoding tasks. PCS
+devices may also include PMA (Physical Medium Attachment) components. PCS
+devices transfer data between the Link-layer MAC device, and the rest of the
+physical layer, typically via a serdes. The output of the serdes may be
+connected more-or-less directly to the medium when using fiber-optic or
+backplane connections (1000BASE-SX, 1000BASE-KX, etc). It may also communicate
+with a separate PHY (such as over SGMII) which handles the connection to the
+medium (such as 1000BASE-T).
+
+Remark on usage of .mac_select_pcs and fw_node PCS
+--------------------------------------------------
+
+There are generally two ways to look up a PCS device.
+
+1. MAC OP struct .mac_select_pcs (considered deprecated)
+2. Internal PCS handling with ``num_possible_pcs`` and ``fill_available_pcs``
+
+Implementation 1 leaves the entire handling of the PCS to the MAC
+driver with the selection of the PCS driven by .mac_select_pcs.
+Custom implementations are required if the PCS is external to the MAC
+and needs to be handled by a separate driver.
+
+Implementation 2 makes the phylink core code to select the PCS
+provided by ``num_possible_pcs`` and ``fill_available_pcs`` either
+via internal MAC handling or firmware node (fwnode)
+
+Implementation 1 is considered deprecated and it's suggested to
+switch to implementation 2 and where possible switch to firmware
+node design.
+
+.. _pcs_fwnode:
+
+Looking up PCS Devices (fwnode implementation)
+-----------------------------------------------
+
+The lookup of a PCS device follows the common producer/consumer implementation
+used by similar subsystems with a ``#pcs-cells`` on the producer and a
+``pcs-handle`` property on the consumer::
+
+    pcs: pcs {
+        // ...
+        #pcs-cells = <0>;
+    };
+
+    ethernet-controller {
+        // ...
+        pcs-handle = <&pcs>;
+    };
+
+On :c:func:`phylink_create`, phylink will use the ``num_possible_pcs``
+value and ``fill_available_pcs`` helper function in
+:c:struct:`phylink_config` to compose the list of available PCS that can be
+used for the phylink instance.
+
+Phylink will then internally handle the selection of the correct PCS for
+the requested interface mode based on the interface modes configured in
+``pcs_interfaces`` in :c:struct:`phylink_config` struct and
+``supported_interfaces`` in :c:struct:`phylink_pcs` struct.
+
+A PCS is considered eligible when the requested interface mode is present
+in both ``pcs_interfaces`` in :c:struct:`phylink_config` struct and
+``supported_interfaces`` in :c:struct:`phylink_pcs` struct.
+
+In :c:struct:`phylink_config`, ``supported_interfaces`` lists the interface
+modes supported by the MAC, and ``pcs_interfaces`` identifies the modes that
+require a dedicated PCS.
+
+For the special implementation where the PCS is internal or part of the MAC
+and a dedicated driver is not needed, it's possible to leave the implementation
+of the PCS to the MAC driver and just implement the ``num_possible_pcs``
+value and ``fill_available_pcs`` helper  function in
+:c:struct:`phylink_config` referencing the local :c:struct:`phylink_pcs`
+struct allocated from the MAC driver.
+
+.. _pcs_consumer:
+
+Using PCS Devices
+-----------------
+
+To use a PCS, either implement the ``mac_select_pcs`` callback of
+:c:struct:`phylink_mac_ops` or configure phylink's PCS selection through
+:c:struct:`phylink_config`. For phylink's PCS selection, set a positive
+``num_possible_pcs``, a ``fill_available_pcs`` callback and a non-empty
+``pcs_interfaces`` bitmap together. If the port can operate without a dedicated
+PCS and none is described, leave all three fields empty and list only the
+interface modes that can operate without a dedicated PCS in
+``supported_interfaces``.
+
+The fwnode implementation exposes simple helpers to parse the PCS from
+the fwnode :c:func:`fwnode_phylink_pcs_count` and
+:c:func:`fwnode_phylink_pcs_parse`. The :c:func:`fwnode_phylink_pcs_count` helper
+takes the fwnode where the ``pcs-handle`` should be parsed and return the
+number of PCS entries described in the fwnode.
+The :c:func:`fwnode_phylink_pcs_parse` helper takes three arguments,
+the fwnode where the ``pcs-handle`` should be parsed, an allocated array
+of :c:struct:`phylink_pcs` pointer where to put the parsed PCS from the fwnode
+and the maximum number of PCS to parse.
+The parser fills the array with the available PCS and returns the number of
+entries stored. It skips individual references for which :c:func:`fwnode_pcs_get`
+returns ``-ENODEV``. If the fwnode lacks a ``pcs-handle`` property, the parser
+itself returns ``-ENODEV``.
+
+A phylink instance may use multiple PCS devices. The maximum number is reported
+through ``num_possible_pcs``.
+
+It's mandatory to specify for what interface a PCS is needed. This can be done
+by filling the ``pcs_interfaces`` in :c:struct:`phylink_config` struct.
+If the requested interface mode is not present in this bitmask, phylink does
+not search for a PCS for  that specific mode. (example MAC doesn't need a PCS
+for SGMII but require one for USXGMII)
+
+Starting with a zero-initialized configuration, the following example adds
+USXGMII only when :c:func:`fwnode_phylink_pcs_count` finds a PCS reference.
+The count is zero when ``pcs-handle`` is absent or ``CONFIG_FWNODE_PCS`` is
+disabled. A reference still counts when its provider has yet to probe::
+
+   static int mac_fill_available_pcs(struct phylink_config *config,
+                                     struct phylink_pcs **available_pcs,
+                                     unsigned int num_possible_pcs)
+   {
+        struct device *dev = config->dev;
+
+        return fwnode_phylink_pcs_parse(dev_fwnode(dev), available_pcs,
+                                        num_possible_pcs);
+   }
+
+   static int mac_setup_phylink(struct net_device *netdev)
+   {
+      struct phylink_config *config;
+
+      // ...
+
+      config->dev = &netdev->dev;
+
+      // ...
+
+      __set_bit(PHY_INTERFACE_MODE_INTERNAL, config->supported_interfaces);
+      __set_bit(PHY_INTERFACE_MODE_SGMII, config->supported_interfaces);
+      __set_bit(PHY_INTERFACE_MODE_1000BASEX, config->supported_interfaces);
+
+      config->num_possible_pcs = fwnode_phylink_pcs_count(dev_fwnode(config->dev));
+      if (config->num_possible_pcs) {
+          config->fill_available_pcs = mac_fill_available_pcs;
+          __set_bit(PHY_INTERFACE_MODE_USXGMII, config->supported_interfaces);
+          __set_bit(PHY_INTERFACE_MODE_USXGMII, config->pcs_interfaces);
+      }
+
+      phylink = phylink_create(config, //...
+
+Phylink allocates a temporary array of ``num_possible_pcs`` pointers to
+:c:struct:`phylink_pcs` and passes it to ``fill_available_pcs``. The
+callback fills the array with pointers to existing PCS instances. It must
+stay within the capacity passed as the third argument and use the array
+only for the duration of the call. Phylink frees the array after processing
+the entries.
+
+Phylink calls ``fill_available_pcs`` during :c:func:`phylink_create` and can
+call it again to refresh the list on provider notifications.
+
+Phylink manages PCS attachment, selection and detachment. Each PCS can
+attach to only one phylink instance at a time. The MAC driver or PCS
+provider owns the PCS and must keep it and the resources used by its
+callbacks valid until teardown completes. For a PCS supplied directly by
+the MAC driver, this means keeping it valid until :c:func:`phylink_destroy`
+returns. For a provider's PCS, keep it valid until
+:c:func:`fwnode_pcs_del_provider` returns or managed provider removal
+completes.
+
+.. _pcs_producer:
+
+Writing PCS Drivers
+-------------------
+
+To write a PCS driver, first implement :c:struct:`phylink_pcs_ops`. Then,
+register your PCS in your probe function using :c:func:`fwnode_pcs_add_provider`.
+The :c:func:`fwnode_pcs_add_provider` takes three arguments, the fwnode where
+the PCS provider should be registered to, a xlate function to return the requested
+PCS based on ``#pcs-cells`` and a pointer to reference private data for the xlate
+function.
+
+The PCS will then be registered to a global list of PCS provider that the
+PCS fwnode implementation will use to parse it.
+
+For the simple case where the PCS driver expose a single PCS,
+:c:func:`fwnode_pcs_simple_xlate` can be used as the xlate function.
+
+You must call :c:func:`fwnode_pcs_del_provider` from your remove function
+on driver detach.
+
+A devm variant, :c:func:`devm_fwnode_pcs_add_provider`, is available to
+automatically release the PCS provider on driver detach.
+Arrange for devres to unregister the provider before releasing the PCS and
+the resources used by its callbacks.
+
+It's worth to mention that xlate function MUST reference already allocated
+:c:struct:`phylink_pcs` pointer and MUST NOT dynamically allocate new PCS.
+The returned pointer is used to identify the PCS across provider lookup and
+removal notifications.
+
+Late PCS registration handling
+------------------------------
+
+It's possible that a PCS becomes available after the MAC finishes probing.
+If the provider has yet to register, :c:func:`fwnode_pcs_get` returns
+``-ENODEV`` for the reference. :c:func:`fwnode_phylink_pcs_parse` skips that
+reference, so MAC probing can continue.
+
+This is to prevent race condition with particular devices that register
+MAC and PCS with USB or PCIe and require the MAC to be registered before
+the PCS.
+
+The phylink logic correctly handle this special case and keep the phylink
+instance in a fail condition.
+
+Each phylink instance with a non-empty ``pcs_interfaces`` bitmap registers
+for PCS provider notifications. When processing a provider addition or
+removal, the ``pcs_provider_notify()`` callback reparses the available PCS
+through ``fill_available_pcs`` and refreshes the instance's PCS list.
+
+Removing the active PCS forces a major reconfiguration if the link is
+enabled. If a previous major configuration failed, a change to the PCS list
+forces a retry while phylink is running.
+
+In an SFP scenario, with no currently usable interface, phylink defers module
+insertion with ``-EAGAIN`` if the module supports an interface listed in
+``pcs_interfaces`` and the SFP socket waits with its transmitter disabled.
+After phylink adds a PCS to its list and refreshes its interface mask, it
+calls ``sfp_upstream_retry_module()`` and if there is usable interface,
+the SFP the module insertion is retried.
+
+Advertisement handling
+----------------------
+
+For links without a PHY, phylink preserves user advertisement restrictions
+when it rebuilds capabilities after a PCS provider change. This includes link
+modes restricted through ``ethtool -s`` and pause modes restricted through
+``ethtool -A``. Removing an SFP module clears the restrictions for that
+module.
+
+With an attached PHY, phylib owns the active advertisement. Phylink limits
+the initial PHY advertisement to the validated link modes. A PCS provider
+refresh subsequently revalidates phylib's current advertisement for
+phylink's own state. The ethtool settings path filters the request against
+the currently supported modes before passing it to phylib. Modes filtered
+out of a request while the PCS is unavailable must be requested again once
+those modes are available.
+
+API Reference
+-------------
+
+.. kernel-doc:: include/linux/pcs/pcs.h
+   :internal:
+
+.. kernel-doc:: include/linux/pcs/pcs-provider.h
+   :internal:
diff --git a/Documentation/networking/sfp-phylink.rst b/Documentation/networking/sfp-phylink.rst
index 5bf285d73e8a..90d8fa1a6972 100644
--- a/Documentation/networking/sfp-phylink.rst
+++ b/Documentation/networking/sfp-phylink.rst
@@ -311,33 +311,23 @@ this documentation.
 
         priv->pcs = lynx_pcs_create_mdiodev(bus, 0);
 
-    Some PCS can be recovered based on firmware information:
-
-    .. code-block:: c
-
-        priv->pcs = lynx_pcs_create_fwnode(of_fwnode_handle(node));
-
-12. Populate the :c:func:`mac_select_pcs` callback and add it to your
-    :c:type:`struct phylink_mac_ops <phylink_mac_ops>` set of ops. This function
-    must return a pointer to the relevant :c:type:`struct phylink_pcs <phylink_pcs>`
-    that will be used for the requested link configuration:
-
-    .. code-block:: c
-
-        static struct phylink_pcs *foo_select_pcs(struct phylink_config *config,
-                                                  phy_interface_t interface)
-        {
-                struct foo_priv *priv = container_of(config, struct foo_priv,
-                                                     phylink_config);
-
-                if ( /* 'interface' needs a PCS to function */ )
-                        return priv->pcs;
-
-                return NULL;
-        }
-
-    See :c:func:`mvpp2_select_pcs` for an example of a driver that has multiple
-    internal PCS.
+    PCS that should be recovered based on firmware information should implement
+    the external PCS as a :ref:`PCS provider <pcs_producer>` and reference it
+    with the use of PCS fwnode helper :ref:`PCS fwnode helper <pcs_fwnode>`.
+
+12. To let phylink select the PCS, set a positive ``num_possible_pcs``, a
+    ``fill_available_pcs`` callback and a non-empty ``pcs_interfaces`` bitmap
+    together in your :c:type:`struct phylink_config <phylink_config>`. Set
+    ``pcs_interfaces`` to the interface modes that require a dedicated PCS.
+    If the port has no possible dedicated PCS, leave all three fields
+    empty.
+
+    Refer to :ref:`Documentation/networking/pcs.rst <pcs_consumer>` for
+    further details and examples.
+
+    Notice that the previous implementation of populating
+    :c:func:`mac_select_pcs` is considered deprecated in favor of the new
+    described above.
 
 13. Fill-in all the :c:type:`phy_interface_t <phy_interface_t>` (i.e. all MAC to
     PHY link modes) that your MAC can output. The following example shows a
-- 
2.55.0


